#!/usr/bin/env python3
"""
ShotZombie - PC side of the EGO-XZ7 zombie shooter.

Three buttons on the board (BTNL / BTNC / BTNR) shoot the left / middle /
right lane. Zombies are stacked in rows; only the BOTTOM zombie can be shot.
Press the button of the lane it stands in to kill it. A wrong button makes the
zombie jump for 0.5 s and locks the buttons (in the game AND in the FPGA).
You have 30 seconds - kill as many zombies as you can.

The board buttons are the only way to shoot, so a board connection is required
(see shotzombie/README.md):
    python shotzombie.py --tcp 192.168.50.20:5555   # PetaLinux + zombie_bridge
    python shotzombie.py --serial COM5              # bare-metal bridge / zombie_bridge -s
"""
import argparse
import math
import queue
import random
import socket
import sys
import threading
import time

LANES = 3
ROWS = 6
GAME_TIME = 30.0
LOCK_TIME = 0.5
LANE_NAMES = ("L", "C", "R")


# ============================================================================ game logic
class ZombieGame:
    """Pure game rules (no pygame) - unit tested in test_shotzombie.py."""

    def __init__(self, rows=ROWS, duration=GAME_TIME, lock_time=LOCK_TIME, rng=None):
        self.rows = rows
        self.duration = duration
        self.lock_time = lock_time
        self.rng = rng or random.Random()
        self.state = "title"
        self.zombies = []
        self.kills = 0
        self.misses = 0
        self.start_t = 0.0
        self.end_t = 0.0
        self.lock_until = 0.0

    def _new_zombie(self):
        return {"lane": self.rng.randrange(LANES), "variant": self.rng.randrange(4)}

    def start(self, now):
        self.zombies = [self._new_zombie() for _ in range(self.rows)]
        self.kills = 0
        self.misses = 0
        self.start_t = now
        self.end_t = now + self.duration
        self.lock_until = 0.0
        self.state = "play"

    @property
    def target_lane(self):
        return self.zombies[0]["lane"] if self.zombies else None

    def time_left(self, now):
        if self.state != "play":
            return 0.0 if self.state == "over" else self.duration
        return max(0.0, self.end_t - now)

    def locked(self, now):
        return now < self.lock_until

    def update(self, now):
        if self.state == "play" and now >= self.end_t:
            self.state = "over"
            return True          # game just finished
        return False

    def shoot(self, lane, now):
        """Returns 'kill', 'miss', 'locked' or 'ignored'."""
        if self.state != "play":
            return "ignored"
        if self.update(now):
            return "ignored"
        if self.locked(now):
            return "locked"
        if lane == self.target_lane:
            self.kills += 1
            self.zombies.pop(0)
            self.zombies.append(self._new_zombie())
            return "kill"
        self.misses += 1
        self.lock_until = now + self.lock_time
        return "miss"


# ============================================================================ board links
class BoardLink:
    """Base class: background reader -> queue of lane numbers. send() writes one command line."""

    name = "board"

    def __init__(self):
        self.events = queue.Queue()
        self.connected = False
        self.hello = False
        self._stop = threading.Event()

    def start(self):
        threading.Thread(target=self._reader, daemon=True).start()

    def _handle_line(self, line):
        parts = line.strip().split()
        if not parts:
            return
        if parts[0] == "BTN" and len(parts) >= 2 and parts[1].isdigit():
            lane = int(parts[1])
            if 0 <= lane < LANES:
                self.events.put(lane)
        elif parts[0] == "HELLO":
            self.hello = True

    def _reader(self):
        pass

    def send(self, cmd):
        pass

    def close(self):
        self._stop.set()


class TcpLink(BoardLink):
    def __init__(self, host, port):
        super().__init__()
        self.host, self.port = host, port
        self.name = "TCP %s:%d" % (host, port)
        self.sock = None
        self.lock = threading.Lock()

    def _reader(self):
        while not self._stop.is_set():
            try:
                s = socket.create_connection((self.host, self.port), timeout=3)
                s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
                s.settimeout(None)
                with self.lock:
                    self.sock = s
                self.connected = True
                self.send("START")
                self.send("LEDAUTO")
                buf = b""
                while not self._stop.is_set():
                    data = s.recv(1024)
                    if not data:
                        break
                    buf += data
                    while b"\n" in buf:
                        line, buf = buf.split(b"\n", 1)
                        self._handle_line(line.decode("ascii", "ignore"))
            except OSError:
                pass
            self.connected = False
            with self.lock:
                self.sock = None
            time.sleep(1.0)          # retry

    def send(self, cmd):
        with self.lock:
            if self.sock:
                try:
                    self.sock.sendall((cmd + "\n").encode("ascii"))
                except OSError:
                    pass

    def close(self):
        self.send("STOP")
        super().close()
        with self.lock:
            if self.sock:
                self.sock.close()


class SerialLink(BoardLink):
    def __init__(self, port, baud):
        super().__init__()
        import serial  # pyserial
        self.serial_mod = serial
        self.port, self.baud = port, baud
        self.name = "serial %s" % port
        self.ser = None
        self.lock = threading.Lock()

    def _reader(self):
        while not self._stop.is_set():
            try:
                ser = self.serial_mod.Serial(self.port, self.baud, timeout=0.1)
                with self.lock:
                    self.ser = ser
                self.connected = True
                self.send("START")
                self.send("LEDAUTO")
                buf = b""
                while not self._stop.is_set():
                    data = ser.read(256)
                    if data:
                        buf += data
                        while b"\n" in buf:
                            line, buf = buf.split(b"\n", 1)
                            self._handle_line(line.decode("ascii", "ignore"))
            except (OSError, self.serial_mod.SerialException):
                pass
            self.connected = False
            with self.lock:
                self.ser = None
            time.sleep(1.0)

    def send(self, cmd):
        with self.lock:
            if self.ser:
                try:
                    self.ser.write((cmd + "\n").encode("ascii"))
                except (OSError, self.serial_mod.SerialException):
                    pass

    def close(self):
        self.send("STOP")
        super().close()


# ============================================================================ pygame front end
def run(args):
    import pygame

    W, H = 900, 760
    FIELD_L, FIELD_R = 70, W - 70
    FIELD_TOP, BASE_Y = 150, H - 175
    LANE_W = (FIELD_R - FIELD_L) / LANES
    ROW_H = (BASE_Y - FIELD_TOP) / (ROWS - 0.3)

    pygame.init()
    screen = pygame.display.set_mode((W, H))
    pygame.display.set_caption("ShotZombie - EGO-XZ7")
    clock = pygame.time.Clock()

    def font(size, bold=True):
        return pygame.font.SysFont("microsoftjhengheiui,microsoftjhenghei,mingliu,simhei,notosanscjktc,arial",
                                   size, bold=bold)

    F_HUGE, F_BIG, F_MID, F_SMALL = font(84), font(46), font(28), font(20, False)

    # ---------------------------------------------------------------- sounds (synthesised, optional)
    sounds = {}
    try:
        from array import array
        pygame.mixer.init(22050, -16, 1, 256)

        def tone(freqs, ms, vol=0.35, noise=0.0, decay=6.0):
            n = int(22050 * ms / 1000)
            rnd = random.Random(1)
            buf = array("h")
            for i in range(n):
                t = i / 22050.0
                f = freqs[0] + (freqs[-1] - freqs[0]) * i / n
                v = math.copysign(1.0, math.sin(2 * math.pi * f * t)) * (1 - noise)
                v += (rnd.random() * 2 - 1) * noise
                v *= vol * math.exp(-decay * i / n)
                buf.append(int(v * 32767))
            return pygame.mixer.Sound(buffer=buf.tobytes())

        sounds = {"kill": tone([900, 200], 120, noise=0.6),
                  "miss": tone([180, 90], 300, vol=0.3, decay=3),
                  "end": tone([600, 300], 600, vol=0.25, decay=2)}
    except Exception:
        sounds = {}

    def play(name):
        if name in sounds:
            sounds[name].play()

    # ---------------------------------------------------------------- static background
    bg = pygame.Surface((W, H))
    for y in range(H):
        k = y / H
        bg.fill((int(18 + 20 * k), int(14 + 26 * k), int(40 + 20 * k)), (0, y, W, 1))
    pygame.draw.circle(bg, (235, 235, 200), (W - 130, 80), 42)
    pygame.draw.circle(bg, (25, 22, 48), (W - 112, 70), 40)
    rnd = random.Random(7)
    for _ in range(70):
        bg.set_at((rnd.randrange(W), rnd.randrange(FIELD_TOP)), (200, 200, 230))
    pygame.draw.rect(bg, (28, 40, 26), (0, FIELD_TOP - 10, W, BASE_Y - FIELD_TOP + 40))
    for _ in range(14):   # tombstones
        x, y = rnd.randrange(20, W - 20), rnd.randrange(FIELD_TOP, BASE_Y)
        pygame.draw.rect(bg, (60, 62, 70), (x - 10, y - 18, 20, 24), border_radius=8)
    for i in range(1, LANES):
        x = int(FIELD_L + LANE_W * i)
        pygame.draw.line(bg, (60, 80, 55), (x, FIELD_TOP), (x, BASE_Y + 30), 3)

    # ---------------------------------------------------------------- drawing helpers
    SKINS = [(110, 170, 90), (130, 160, 110), (95, 150, 120), (150, 170, 80)]
    SHIRTS = [(90, 60, 120), (120, 50, 50), (50, 80, 120), (110, 100, 60)]

    def lane_x(lane, row):
        cx = FIELD_L + LANE_W * (lane + 0.5)
        return W / 2 + (cx - W / 2) * (1 - 0.05 * row)

    def draw_zombie(surf, cx, feet_y, s, t, variant, flash=False):
        skin = (230, 80, 80) if flash else SKINS[variant]
        shirt = SHIRTS[variant]
        sway = math.sin(t * 4 + cx * 0.05) * 3 * s
        leg_h, body_h, body_w, head_r = 26 * s, 44 * s, 38 * s, 19 * s
        hip = feet_y - leg_h
        step = math.sin(t * 6 + cx) * 4 * s
        pygame.draw.rect(surf, (50, 50, 70), (cx - 14 * s, hip, 11 * s, leg_h + step))
        pygame.draw.rect(surf, (50, 50, 70), (cx + 3 * s, hip, 11 * s, leg_h - step))
        top = hip - body_h
        pygame.draw.rect(surf, shirt, (cx - body_w / 2 + sway, top, body_w, body_h), border_radius=int(6 * s))
        pygame.draw.polygon(surf, (30, 30, 40), [(cx + sway - 6 * s, hip), (cx + sway, hip - 12 * s),
                                                 (cx + sway + 6 * s, hip)])
        for side in (-1, 1):   # arms reaching forward
            ax = cx + sway + side * body_w / 2
            reach = math.sin(t * 5 + side) * 4 * s
            pygame.draw.line(surf, shirt, (ax, top + 8 * s), (ax + side * 20 * s, top + 2 * s + reach), int(9 * s))
            pygame.draw.circle(surf, skin, (int(ax + side * 22 * s), int(top + 2 * s + reach)), int(6 * s))
        hx, hy = cx + sway * 1.5, top - head_r * 0.85
        pygame.draw.circle(surf, skin, (int(hx), int(hy)), int(head_r))
        pygame.draw.circle(surf, (255, 235, 120), (int(hx - 7 * s), int(hy - 3 * s)), int(5 * s))
        pygame.draw.circle(surf, (255, 235, 120), (int(hx + 7 * s), int(hy - 3 * s)), int(5 * s))
        pygame.draw.circle(surf, (200, 0, 0), (int(hx - 7 * s), int(hy - 3 * s)), max(1, int(2 * s)))
        pygame.draw.circle(surf, (200, 0, 0), (int(hx + 7 * s), int(hy - 3 * s)), max(1, int(2 * s)))
        pygame.draw.rect(surf, (40, 10, 10), (hx - 8 * s, hy + 6 * s, 16 * s, 6 * s))
        for k in range(3):
            pygame.draw.rect(surf, (230, 230, 210), (hx - 6 * s + k * 5 * s, hy + 6 * s, 3 * s, 3 * s))

    def text(surf, s, f, color, center):
        img = f.render(s, True, color)
        surf.blit(img, img.get_rect(center=center))

    # ---------------------------------------------------------------- link
    if args.tcp:
        host, _, port = args.tcp.partition(":")
        link = TcpLink(host, int(port or 5555))
    else:
        link = SerialLink(args.serial, args.baud)
    link.start()

    game = ZombieGame(duration=args.time)
    particles, tracers, corpses, popups = [], [], [], []
    scroll = 0.0
    over_t = 0.0
    pressed_flash = [0.0] * LANES
    best = 0
    running = True

    def on_lane(lane, now):
        nonlocal scroll, over_t
        pressed_flash[lane] = now
        if game.state in ("title",) or (game.state == "over" and now - over_t > 1.5):
            game.start(now)
            link.send("LEDAUTO")
            return
        res = game.shoot(lane, now)
        bx = lane_x(lane, 0)
        if res == "kill":
            play("kill")
            tracers.append((now, lane, True))
            corpses.append({"t": now, "x": bx, "variant": 0})
            popups.append((now, bx, BASE_Y - 140, "+1", (120, 255, 120)))
            for _ in range(24):
                a = random.uniform(0, 2 * math.pi)
                v = random.uniform(80, 360)
                particles.append([bx, BASE_Y - 50, math.cos(a) * v, math.sin(a) * v - 200, now,
                                  random.choice([(90, 200, 70), (150, 20, 20), (60, 140, 50)])])
            scroll = 1.0
        elif res == "miss":
            play("miss")
            tracers.append((now, lane, False))
            popups.append((now, bx, BASE_Y - 140, "MISS", (255, 90, 90)))
            link.send("LOCK %d" % int(game.lock_time * 1000))

    while running:
        dt = clock.tick(60) / 1000.0
        now = time.monotonic()

        for e in pygame.event.get():
            if e.type == pygame.QUIT or (e.type == pygame.KEYDOWN and e.key == pygame.K_ESCAPE):
                running = False
        while True:                                       # board buttons
            try:
                on_lane(link.events.get_nowait(), now)
            except queue.Empty:
                break

        if game.update(now):
            over_t = now
            best = max(best, game.kills)
            play("end")
            link.send("LED %d" % (game.kills & 0xFF))     # show score on the board LEDs

        scroll = max(0.0, scroll - dt / 0.09)

        # ------------------------------------------------------------ draw
        screen.blit(bg, (0, 0))
        locked = game.state == "play" and game.locked(now)

        if game.state in ("play", "over"):
            # zombies, top row first so the bottom one is drawn in front
            for row in range(len(game.zombies) - 1, -1, -1):
                z = game.zombies[row]
                r = row + scroll
                s = 1.25 * (1 - 0.09 * r)
                x = lane_x(z["lane"], r)
                y = BASE_Y - r * ROW_H
                jump = 0.0
                if row == 0 and locked:
                    k = (now - (game.lock_until - game.lock_time)) / game.lock_time
                    jump = math.sin(math.pi * min(1.0, k)) * 80     # one 0.5 s hop
                draw_zombie(screen, x, y - jump, s, now, z["variant"], flash=(row == 0 and locked))
                if row == 0 and game.state == "play":
                    col = (255, 80, 80) if locked else (255, 230, 80)
                    cy = int(y - jump - 60 * s)
                    pygame.draw.circle(screen, col, (int(x), cy), int(48 * s), 3)
                    pygame.draw.line(screen, col, (x - 60 * s, cy), (x + 60 * s, cy), 2)
                    pygame.draw.line(screen, col, (x, cy - 60 * s), (x, cy + 60 * s), 2)

            # dying zombies sink and fade
            for c in corpses[:]:
                k = (now - c["t"]) / 0.35
                if k >= 1:
                    corpses.remove(c)
                    continue
                tmp = pygame.Surface((160, 200), pygame.SRCALPHA)
                draw_zombie(tmp, 80, 190, 1.25 * (1 - 0.5 * k), now, 0, flash=True)
                tmp.set_alpha(int(255 * (1 - k)))
                screen.blit(tmp, (c["x"] - 80, BASE_Y - 190 + k * 40))

        # tracers
        for tr in tracers[:]:
            k = (now - tr[0]) / 0.12
            if k >= 1:
                tracers.remove(tr)
                continue
            x = lane_x(tr[1], 0)
            col = (255, 255, 180) if tr[2] else (255, 80, 80)
            pygame.draw.line(screen, col, (x, H - 110), (x, BASE_Y - 70), max(1, int(8 * (1 - k))))

        # particles
        for p in particles[:]:
            age = now - p[4]
            if age > 0.8:
                particles.remove(p)
                continue
            p[0] += p[2] * dt
            p[1] += p[3] * dt
            p[3] += 900 * dt
            pygame.draw.circle(screen, p[5], (int(p[0]), int(p[1])), max(1, int(6 * (1 - age / 0.8))))

        for pu in popups[:]:
            k = (now - pu[0]) / 0.6
            if k >= 1:
                popups.remove(pu)
                continue
            text(screen, pu[3], F_BIG, pu[4], (pu[1], pu[2] - 50 * k))

        # button pads
        for lane in range(LANES):
            x = FIELD_L + LANE_W * lane
            hot = now - pressed_flash[lane] < 0.12
            col = (90, 30, 30) if locked else ((200, 170, 60) if hot else (45, 45, 70))
            rect = pygame.Rect(int(x + 12), H - 150, int(LANE_W - 24), 80)
            pygame.draw.rect(screen, col, rect, border_radius=14)
            pygame.draw.rect(screen, (200, 200, 220), rect, 2, border_radius=14)
            label = "LOCKED" if locked else "BTN" + LANE_NAMES[lane]
            text(screen, label, F_MID, (255, 255, 255), rect.center)

        # HUD
        tl = game.time_left(now)
        pygame.draw.rect(screen, (40, 40, 60), (20, 20, W - 40, 16), border_radius=8)
        if game.state == "play":
            frac = tl / game.duration
            col = (90, 220, 90) if frac > 0.33 else (240, 90, 60)
            pygame.draw.rect(screen, col, (20, 20, int((W - 40) * frac), 16), border_radius=8)
        text(screen, "時間 %4.1f" % tl, F_BIG, (255, 255, 255), (170, 85))
        text(screen, "擊殺 %d" % game.kills, F_BIG, (140, 255, 140), (W / 2, 85))
        text(screen, "失誤 %d" % game.misses, F_MID, (255, 140, 140), (W - 150, 85))
        status = ("● " if link.connected else "○ ") + link.name
        if not link.connected:
            status += " (連線中...)"
        st = F_SMALL.render(status, True, (120, 230, 120) if link.connected else (200, 200, 200))
        screen.blit(st, (14, H - 32))

        if locked:
            pygame.draw.rect(screen, (255, 40, 40), (0, 0, W, H), 8)

        if game.state == "title":
            shade = pygame.Surface((W, H), pygame.SRCALPHA)
            shade.fill((0, 0, 0, 150))
            screen.blit(shade, (0, 0))
            draw_zombie(screen, W / 2, 440, 1.7, now, 0)
            text(screen, "SHOT ZOMBIE", F_HUGE, (140, 255, 110), (W / 2, 190))
            text(screen, "按下最下面殭屍所在那一列的按鈕！", F_MID, (255, 255, 255), (W / 2, 480))
            text(screen, "按錯 → 殭屍跳起 0.5 秒、按鈕鎖住   限時 %d 秒" % game.duration, F_SMALL,
                 (230, 230, 230), (W / 2, 520))
            text(screen, "按任意按鈕開始", F_BIG, (255, 230, 90), (W / 2, 575))
        elif game.state == "over":
            shade = pygame.Surface((W, H), pygame.SRCALPHA)
            shade.fill((0, 0, 0, 170))
            screen.blit(shade, (0, 0))
            text(screen, "時間到！", F_HUGE, (255, 230, 90), (W / 2, 220))
            text(screen, "消滅殭屍 %d 隻" % game.kills, F_HUGE, (140, 255, 110), (W / 2, 330))
            acc = game.kills / max(1, game.kills + game.misses) * 100
            text(screen, "失誤 %d 次   命中率 %.0f%%   最佳 %d" % (game.misses, acc, best), F_MID,
                 (230, 230, 230), (W / 2, 410))
            if now - over_t > 1.5:
                text(screen, "按任意按鈕再玩一次", F_BIG, (255, 255, 255), (W / 2, 500))

        pygame.display.flip()

    link.close()
    pygame.quit()


def main():
    ap = argparse.ArgumentParser(description="ShotZombie PC game for the EGO-XZ7 board")
    board = ap.add_mutually_exclusive_group(required=True)
    board.add_argument("--tcp", metavar="HOST[:PORT]", help="board running zombie_bridge (PetaLinux)")
    board.add_argument("--serial", metavar="PORT", help="USB-UART of the board, e.g. COM5")
    ap.add_argument("--baud", type=int, default=115200)
    ap.add_argument("--time", type=float, default=GAME_TIME, help="game length in seconds")
    run(ap.parse_args())


if __name__ == "__main__":
    sys.exit(main())
