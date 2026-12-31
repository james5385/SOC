"""Start the ShotZombie bridge on the board's Linux console and check it.

  python start_bridge.py [--port COM5]     start (exit code 0 = ready)
  python start_bridge.py --stop            stop it, console returns to bash

Needs: Linux booted and the console logged in as root, PuTTY closed,
shotzombie.bit already in the PL (tools/program_pl.tcl).
If /root/zombie_bridge_devmem.py is missing on the board it is uploaded again.
"""
import argparse
import os
import sys
import time

import serial

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import board_console  # noqa: E402

REMOTE = "/root/zombie_bridge_devmem.py"
LOCAL = os.path.join(HERE, "..", "sw", "linux", "app", "zombie_bridge_devmem.py")


def send(s, line):
    data = (line + "\n").encode()
    for i in range(0, len(data), 16):
        s.write(data[i:i + 16])
        time.sleep(0.004)


def read_for(s, sec):
    end, out = time.time() + sec, b""
    while time.time() < end:
        out += s.read(1024)
    return out.decode("ascii", "replace")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", default="COM5")
    ap.add_argument("--stop", action="store_true")
    a = ap.parse_args()

    s = None
    for _ in range(10):      # the port is briefly busy right after xsct / a closed game
        try:
            s = serial.Serial(a.port, 115200, timeout=0.2)
            break
        except serial.SerialException as e:
            err = e
            time.sleep(1.0)
    if s is None:
        print("Cannot open %s (%s). Close PuTTY / the game, check the USB cable." % (a.port, err))
        return 1

    try:
        # leave a bridge that may still be running, get back to the shell
        send(s, "EXIT")
        time.sleep(0.8)
        s.reset_input_buffer()
        send(s, "")
        prompt = read_for(s, 1.5)
        if a.stop:
            print("bridge stopped" if "#" in prompt else prompt)
            return 0
        if "login:" in prompt or "assword" in prompt:
            print("The board is at the login prompt. Log in as root once with PuTTY,")
            print("close PuTTY, then run this again.")
            return 2
        if "#" not in prompt:
            print("No shell prompt on %s yet (board still booting?). Output was:\n%s" % (a.port, prompt))
            return 3

        # the echoed command shows FOUND''OK, only real output contains FOUNDOK
        check = board_console.run(s, "ls %s >/dev/null && echo FOUND''OK" % REMOTE, 3, quiet=True)
        if "FOUNDOK" not in check:
            print("bridge script not on the board, uploading ...")
            board_console.put(s, LOCAL, REMOTE)

        s.reset_input_buffer()
        send(s, "python3 %s -s" % REMOTE)
        out = read_for(s, 5)
        send(s, "PING")
        out += read_for(s, 1)
        if "HELLO SHOTZOMBIE" in out and "PONG" in out:
            print("bridge OK - board buttons ready")
            return 0
        print("bridge NOT responding. Board output:\n" + out)
        if "not found" in out:
            print("-> The FPGA has no ShotZombie bitstream: run tools/program_pl.tcl first.")
        return 4
    finally:
        s.close()


if __name__ == "__main__":
    sys.exit(main())
