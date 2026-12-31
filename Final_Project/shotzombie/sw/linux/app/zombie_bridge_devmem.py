#!/usr/bin/env python3
"""
zombie_bridge_devmem.py - user-space Linux bridge for the ShotZombie IP.

For board images WITHOUT the shotzombie.ko kernel driver (e.g. the Debian 8 /
kernel 4.0 SD image): maps the AXI-Lite registers through /dev/mem and polls
the hardware event FIFO. Speaks the same line protocol as zombie_bridge.c.
Python 3.4 compatible (runs on the board).

  python3 zombie_bridge_devmem.py --test       # register self-test + show presses for 15 s
  python3 zombie_bridge_devmem.py -s           # bridge on this console (PC: --serial COMx)
                                               # Ctrl-C or "EXIT" line ends it
"""
import mmap
import os
import select
import struct
import sys
import time

SZ_BASE = 0x43C00000
SLCR = 0xF8000000

REG_CTRL, REG_STATUS, REG_EVENT, REG_IRQ = 0x00, 0x04, 0x08, 0x0C
REG_LOCK_MS, REG_LED, REG_TIME, REG_VERSION, REG_SCRATCH = 0x10, 0x20, 0x24, 0x28, 0x2C
CTRL_ENABLE, CTRL_FIFO_CLR, CTRL_LOCK = 0x001, 0x100, 0x200
VERSION = 0x5A0B0100


class Regs(object):
    def __init__(self, fd, base, size=0x1000):
        self.m = mmap.mmap(fd, size, mmap.MAP_SHARED, mmap.PROT_READ | mmap.PROT_WRITE, offset=base)

    def rd(self, off):
        return struct.unpack_from("<I", self.m, off)[0]

    def wr(self, off, val):
        struct.pack_into("<I", self.m, off, val & 0xFFFFFFFF)


def setup_clock(fd, mhz=50):
    """FCLK_CLK0 = IO PLL (1000 MHz) / div0 / div1. The bitstream is built for 50 MHz."""
    slcr = Regs(fd, SLCR)
    cur = slcr.rd(0x170)
    want = (cur & ~((0x3F << 20) | (0x3F << 8) | (0x3 << 4))) | (5 << 8) | ((1000 // 5 // mhz) << 20)
    if cur != want:
        slcr.wr(0x008, 0xDF0D)          # SLCR unlock
        slcr.wr(0x170, want)
        slcr.wr(0x004, 0x767B)          # SLCR lock
    return cur, slcr.rd(0x170), slcr.rd(0x900)


def open_ip():
    fd = os.open("/dev/mem", os.O_RDWR | os.O_SYNC)
    old, new, lvl = setup_clock(fd)
    if lvl & 0xF != 0xF:
        raise SystemExit("PL level shifters disabled (LVL_SHFTR_EN=%#x) - is the PL powered?" % lvl)
    ip = Regs(fd, SZ_BASE)
    ver = ip.rd(REG_VERSION)
    if ver != VERSION:
        raise SystemExit("ShotZombie IP not found at %#x (VERSION=%#x) - program shotzombie.bit first" % (SZ_BASE, ver))
    return ip, old, new


def self_test(seconds=15.0):
    ip, old, new = open_ip()
    print("FCLK0_CTRL %#x -> %#x (50 MHz)" % (old, new))
    print("VERSION  = %#010x  OK" % ip.rd(REG_VERSION))
    ip.wr(REG_SCRATCH, 0x12345678)
    print("SCRATCH  = %#010x  %s" % (ip.rd(REG_SCRATCH), "OK" if ip.rd(REG_SCRATCH) == 0x12345678 else "FAIL"))
    t0 = ip.rd(REG_TIME)
    time.sleep(1.0)
    print("TIME_MS advanced %d ms in 1.0 s (expect ~1000)" % (ip.rd(REG_TIME) - t0))
    for i in range(8):                 # LED walk
        ip.wr(REG_LED, 0x100 | (1 << i))
        time.sleep(0.08)
    ip.wr(REG_LED, 0)
    ip.wr(REG_CTRL, CTRL_FIFO_CLR)
    ip.wr(REG_CTRL, CTRL_ENABLE)
    print("Press BTNL / BTNC / BTNR now (%d s) ..." % seconds)
    sys.stdout.flush()
    end = time.time() + seconds
    names = ("BTNL(left)", "BTNC(mid)", "BTNR(right)")
    while time.time() < end:
        ev = ip.rd(REG_EVENT)
        if ev & 0x80000000:
            print("  press %-11s t=%d ms" % (names[(ev >> 28) & 3], ev & 0x0FFFFFFF))
            sys.stdout.flush()
        else:
            time.sleep(0.005)
    ip.wr(REG_CTRL, 0)
    print("self-test done")


def bridge():
    import termios
    import tty
    ip, _, _ = open_ip()
    ctrl = [0]

    def out(s):
        os.write(1, s.encode("ascii"))

    def cmd(line):
        p = line.split()
        if not p:
            return True
        c = p[0].upper()
        if c == "START":
            ctrl[0] = CTRL_ENABLE
            ip.wr(REG_CTRL, CTRL_FIFO_CLR)
            ip.wr(REG_CTRL, ctrl[0])
        elif c == "STOP":
            ctrl[0] = 0
            ip.wr(REG_CTRL, 0)
        elif c == "LOCK" and len(p) > 1 and p[1].isdigit():
            ip.wr(REG_LOCK_MS, int(p[1]) & 0xFFFF)
            ip.wr(REG_CTRL, ctrl[0] | CTRL_LOCK)
        elif c == "LEDAUTO":
            ip.wr(REG_LED, 0)
        elif c == "LED" and len(p) > 1 and p[1].isdigit():
            ip.wr(REG_LED, 0x100 | (int(p[1]) & 0xFF))
        elif c == "PING":
            out("PONG\r\n")
        elif c == "EXIT":
            return False
        return True

    saved = termios.tcgetattr(0)
    tty.setraw(0)
    buf = b""
    try:
        ip.wr(REG_CTRL, CTRL_FIFO_CLR)
        ip.wr(REG_LED, 0)
        out("HELLO SHOTZOMBIE 1\r\n")
        running = True
        while running:
            r, _, _ = select.select([0], [], [], 0.002)
            if r:
                data = os.read(0, 256)
                if b"\x03" in data:          # Ctrl-C (raw mode)
                    break
                buf += data
                while running:
                    i = min([k for k in (buf.find(b"\n"), buf.find(b"\r")) if k >= 0] or [-1])
                    if i < 0:
                        break
                    line, buf = buf[:i], buf[i + 1:]
                    running = cmd(line.decode("ascii", "ignore"))
                if len(buf) > 256:
                    buf = b""
            ev = ip.rd(REG_EVENT)
            while ev & 0x80000000:
                out("BTN %d %d\r\n" % ((ev >> 28) & 3, ev & 0x0FFFFFFF))
                ev = ip.rd(REG_EVENT)
    finally:
        ip.wr(REG_CTRL, 0)
        ip.wr(REG_LED, 0)
        termios.tcsetattr(0, termios.TCSADRAIN, saved)
        print("\nzombie_bridge stopped")


if __name__ == "__main__":
    if "--test" in sys.argv:
        i = sys.argv.index("--test")
        secs = float(sys.argv[i + 1]) if len(sys.argv) > i + 1 else 15.0
        self_test(secs)
    elif "-s" in sys.argv:
        bridge()
    else:
        print(__doc__)
