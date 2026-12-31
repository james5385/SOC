/*
 * zombie_bridge_bm.c - bare-metal (Xilinx SDK 2018.3, standalone) version of
 * the board bridge, for quick tests without PetaLinux. It speaks exactly the
 * same line protocol as sw/linux/app/zombie_bridge.c over the USB-UART
 * (UART1, 115200 8N1), so the PC game is started with --serial COMx.
 *
 * Uses the AXI-Lite register FIFO (polling). The AXI master / DMA path and
 * the interrupt are exercised by the Linux driver.
 */
#include <stdio.h>
#include <string.h>
#include "xparameters.h"
#include "xil_io.h"
#include "xuartps_hw.h"
#include "xil_printf.h"

#ifdef XPAR_SHOTZOMBIE_0_S00_AXI_BASEADDR
#define SZ_BASE XPAR_SHOTZOMBIE_0_S00_AXI_BASEADDR
#else
#define SZ_BASE 0x43C00000U          /* address assigned in build_hw.tcl */
#endif

#define REG_CTRL      0x00
#define REG_STATUS    0x04
#define REG_EVENT     0x08
#define REG_IRQ_STAT  0x0C
#define REG_LOCK_MS   0x10
#define REG_LED       0x20
#define REG_VERSION   0x28

#define CTRL_ENABLE   0x001
#define CTRL_FIFO_CLR 0x100
#define CTRL_LOCK     0x200

static u32 ctrl;

static void wr(u32 off, u32 v) { Xil_Out32(SZ_BASE + off, v); }
static u32  rd(u32 off)        { return Xil_In32(SZ_BASE + off); }

static void handle_cmd(char *line)
{
	unsigned int v;

	if (!strncmp(line, "START", 5)) {
		ctrl = CTRL_ENABLE;
		wr(REG_CTRL, CTRL_FIFO_CLR);
		wr(REG_CTRL, ctrl);
	} else if (!strncmp(line, "STOP", 4)) {
		ctrl = 0;
		wr(REG_CTRL, ctrl);
	} else if (sscanf(line, "LOCK %u", &v) == 1) {
		wr(REG_LOCK_MS, v & 0xFFFF);
		wr(REG_CTRL, ctrl | CTRL_LOCK);
	} else if (!strncmp(line, "LEDAUTO", 7)) {
		wr(REG_LED, 0);
	} else if (sscanf(line, "LED %u", &v) == 1) {
		wr(REG_LED, 0x100 | (v & 0xFF));
	} else if (!strncmp(line, "PING", 4)) {
		xil_printf("PONG\r\n");
	}
}

int main(void)
{
	char line[64];
	int used = 0;

	if (rd(REG_VERSION) != 0x5A0B0100) {
		xil_printf("ERROR shotzombie IP not found (VERSION=0x%08x)\r\n", rd(REG_VERSION));
		return -1;
	}
	wr(REG_CTRL, CTRL_FIFO_CLR);
	wr(REG_IRQ_STAT, 1);
	wr(REG_LED, 0);
	xil_printf("HELLO SHOTZOMBIE 1\r\n");

	for (;;) {
		/* board -> PC */
		u32 ev = rd(REG_EVENT);
		if (ev & 0x80000000U) {
			xil_printf("BTN %d %d\r\n", (int)((ev >> 28) & 3), (int)(ev & 0x0FFFFFFF));
			wr(REG_IRQ_STAT, 1);
		}

		/* PC -> board */
		while (XUartPs_IsReceiveData(STDIN_BASEADDRESS)) {
			char c = (char)XUartPs_RecvByte(STDIN_BASEADDRESS);

			if (c == '\n' || c == '\r') {
				line[used] = '\0';
				if (used)
					handle_cmd(line);
				used = 0;
			} else if (used < (int)sizeof(line) - 1) {
				line[used++] = c;
			}
		}
	}
	return 0;
}
