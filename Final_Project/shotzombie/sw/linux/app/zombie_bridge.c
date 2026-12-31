/*
 * zombie_bridge - runs on the EGO-XZ7 (PetaLinux), forwards ShotZombie
 * button events from /dev/shotzombie to the PC game and game commands back.
 *
 *   zombie_bridge            TCP server on port 5555 (PC: --tcp <board-ip>:5555)
 *   zombie_bridge -p 6000    other TCP port
 *   zombie_bridge -s         use stdin/stdout (run it on the USB-UART console,
 *                            PC: --serial COMx)
 *
 * Line protocol (ASCII, '\n' terminated)
 *   board -> PC : HELLO SHOTZOMBIE 1
 *                 BTN <lane 0..2> <timestamp_ms>
 *                 PONG
 *   PC -> board : START | STOP | LOCK <ms> | LED <0..255> | LEDAUTO | PING
 */
#include <errno.h>
#include <fcntl.h>
#include <poll.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <termios.h>
#include <unistd.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <sys/socket.h>

#include "shotzombie_uapi.h"     /* from ../driver (Makefile adds -I) */

#define DEV_PATH "/dev/shotzombie"

static int dev_fd = -1;
static int out_fd = -1;          /* where events go: TCP client or stdout */
static int in_fd  = -1;          /* where commands come from              */
static struct termios saved_tio;
static int restore_tio;

static void cleanup(void)
{
	if (dev_fd >= 0) {
		unsigned int led = 0;

		ioctl(dev_fd, SZ_IOC_STOP);
		ioctl(dev_fd, SZ_IOC_SET_LED, &led);
	}
	if (restore_tio)
		tcsetattr(STDIN_FILENO, TCSANOW, &saved_tio);
}

static void on_signal(int sig)
{
	(void)sig;
	cleanup();
	_exit(0);
}

static void send_line(const char *s)
{
	size_t len = strlen(s);

	if (out_fd < 0)
		return;
	while (len) {
		ssize_t n = write(out_fd, s, len);

		if (n < 0) {
			if (errno == EINTR)
				continue;
			return;
		}
		s += n;
		len -= (size_t)n;
	}
}

static void handle_cmd(char *line)
{
	unsigned int v;

	if (!strncmp(line, "START", 5)) {
		ioctl(dev_fd, SZ_IOC_START);
	} else if (!strncmp(line, "STOP", 4)) {
		ioctl(dev_fd, SZ_IOC_STOP);
	} else if (sscanf(line, "LOCK %u", &v) == 1) {
		ioctl(dev_fd, SZ_IOC_LOCK, &v);
	} else if (!strncmp(line, "LEDAUTO", 7)) {
		v = 0;
		ioctl(dev_fd, SZ_IOC_SET_LED, &v);
	} else if (sscanf(line, "LED %u", &v) == 1) {
		v = 0x100 | (v & 0xFF);
		ioctl(dev_fd, SZ_IOC_SET_LED, &v);
	} else if (!strncmp(line, "PING", 4)) {
		send_line("PONG\n");
	}
}

/* accumulate bytes, execute every complete line */
static int pump_input(int fd, char *buf, size_t *used, size_t cap)
{
	ssize_t n = read(fd, buf + *used, cap - 1 - *used);
	char *nl;

	if (n <= 0)
		return -1;
	*used += (size_t)n;
	buf[*used] = '\0';
	while ((nl = strpbrk(buf, "\r\n")) != NULL) {
		*nl = '\0';
		if (*buf)
			handle_cmd(buf);
		*used -= (size_t)(nl + 1 - buf);
		memmove(buf, nl + 1, *used + 1);
	}
	if (*used >= cap - 1)
		*used = 0;   /* garbage line, drop */
	return 0;
}

static void forward_events(void)
{
	struct shotzombie_event ev[16];
	ssize_t n = read(dev_fd, ev, sizeof(ev));
	char line[64];

	for (ssize_t i = 0; i < n / (ssize_t)sizeof(ev[0]); i++) {
		snprintf(line, sizeof(line), "BTN %u %u\n", ev[i].lane, ev[i].timestamp_ms);
		send_line(line);
	}
}

static int tcp_listen(int port)
{
	struct sockaddr_in a;
	int one = 1;

	memset(&a, 0, sizeof(a));
	a.sin_family = AF_INET;
	a.sin_addr.s_addr = htonl(INADDR_ANY);
	a.sin_port = htons((unsigned short)port);
	int s = socket(AF_INET, SOCK_STREAM, 0);

	if (s < 0)
		return -1;
	setsockopt(s, SOL_SOCKET, SO_REUSEADDR, &one, sizeof(one));
	if (bind(s, (struct sockaddr *)&a, sizeof(a)) || listen(s, 1)) {
		close(s);
		return -1;
	}
	return s;
}

int main(int argc, char **argv)
{
	int port = 5555, serial = 0, lfd = -1, opt;
	char cmd[256];
	size_t used = 0;

	while ((opt = getopt(argc, argv, "sp:")) != -1) {
		if (opt == 's')
			serial = 1;
		else if (opt == 'p')
			port = atoi(optarg);
		else {
			fprintf(stderr, "usage: %s [-s] [-p port]\n", argv[0]);
			return 1;
		}
	}

	dev_fd = open(DEV_PATH, O_RDWR | O_NONBLOCK);
	if (dev_fd < 0) {
		perror(DEV_PATH " (is shotzombie.ko loaded?)");
		return 1;
	}
	atexit(cleanup);
	signal(SIGINT, on_signal);
	signal(SIGTERM, on_signal);
	signal(SIGPIPE, SIG_IGN);

	if (serial) {
		struct termios t;

		if (tcgetattr(STDIN_FILENO, &saved_tio) == 0) {
			t = saved_tio;
			cfmakeraw(&t);
			t.c_oflag |= OPOST | ONLCR;   /* keep "\n" -> "\r\n" on the console */
			tcsetattr(STDIN_FILENO, TCSANOW, &t);
			restore_tio = 1;
		}
		in_fd = STDIN_FILENO;
		out_fd = STDOUT_FILENO;
		send_line("HELLO SHOTZOMBIE 1\n");
	} else {
		lfd = tcp_listen(port);
		if (lfd < 0) {
			perror("listen");
			return 1;
		}
		fprintf(stderr, "zombie_bridge: waiting for the PC game on TCP port %d\n", port);
	}

	for (;;) {
		struct pollfd p[3];
		int np = 0, i_dev, i_lst = -1, i_in = -1;

		i_dev = np;
		p[np++] = (struct pollfd){ .fd = dev_fd, .events = POLLIN };
		if (lfd >= 0) {
			i_lst = np;
			p[np++] = (struct pollfd){ .fd = lfd, .events = POLLIN };
		}
		if (in_fd >= 0) {
			i_in = np;
			p[np++] = (struct pollfd){ .fd = in_fd, .events = POLLIN };
		}

		if (poll(p, np, -1) < 0) {
			if (errno == EINTR)
				continue;
			perror("poll");
			break;
		}

		if (p[i_dev].revents & POLLIN)
			forward_events();

		if (i_lst >= 0 && (p[i_lst].revents & POLLIN)) {
			int c = accept(lfd, NULL, NULL);

			if (c >= 0) {
				int one = 1;

				setsockopt(c, IPPROTO_TCP, TCP_NODELAY, &one, sizeof(one));
				if (in_fd >= 0)
					close(in_fd);          /* only one game at a time */
				in_fd = out_fd = c;
				used = 0;
				fprintf(stderr, "zombie_bridge: PC connected\n");
				send_line("HELLO SHOTZOMBIE 1\n");
			}
		}

		if (i_in >= 0 && (p[i_in].revents & (POLLIN | POLLHUP | POLLERR))) {
			if (pump_input(in_fd, cmd, &used, sizeof(cmd)) < 0) {
				if (serial)
					break;
				fprintf(stderr, "zombie_bridge: PC disconnected\n");
				ioctl(dev_fd, SZ_IOC_STOP);
				close(in_fd);
				in_fd = out_fd = -1;
			}
		}
	}
	return 0;
}
