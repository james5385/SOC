"""Talk to the EGO-XZ7 Linux console over the USB-UART (logged-in root shell).

  python board_console.py run  "<shell command>" [--wait 4]
  python board_console.py put  <local file> <remote path>
  python board_console.py cmds <file with one command per line> [--wait 4]

Used to install the ShotZombie bridge on the board from Windows without
network / scp. PuTTY must be closed (the COM port is exclusive).
"""
import argparse
import base64
import sys
import time

import serial


def open_port(port):
    s = serial.Serial(port, 115200, timeout=0.2)
    s.reset_input_buffer()
    return s


def run(s, cmd, wait=4.0, quiet=False):
    # the board's console drops characters when a long line arrives at full
    # speed: send in small paced chunks
    data = (cmd + "\n").encode()
    for i in range(0, len(data), 16):
        s.write(data[i:i + 16])
        s.flush()
        time.sleep(0.004)
    end = time.time() + wait
    out = b""
    while time.time() < end:
        d = s.read(4096)
        if d:
            out += d
            # shell prompt "...# " after the echoed command -> done
            tail = out.rstrip()
            if tail.endswith(b"#") and out.count(b"\n") >= 1:
                end = min(end, time.time() + 0.3)
    text = out.decode("utf-8", "replace")
    if not quiet:
        sys.stdout.write(text + ("\n" if not text.endswith("\n") else ""))
    return text


def put(s, local, remote):
    data = open(local, "rb").read()
    b64 = base64.b64encode(data).decode()
    run(s, "stty -echo", 2, quiet=True)
    run(s, "rm -f /tmp/_up.b64", 2, quiet=True)
    for i in range(0, len(b64), 512):
        run(s, "echo '%s' >> /tmp/_up.b64" % b64[i:i + 512], 2, quiet=True)
    run(s, "base64 -d /tmp/_up.b64 > %s && rm /tmp/_up.b64" % remote, 3, quiet=True)
    run(s, "stty echo", 2, quiet=True)
    run(s, "ls -l %s; md5sum %s" % (remote, remote), 3)
    import hashlib
    print("local md5:", hashlib.md5(data).hexdigest())


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", default="COM5")
    sub = ap.add_subparsers(dest="op", required=True)
    r = sub.add_parser("run"); r.add_argument("cmd"); r.add_argument("--wait", type=float, default=4)
    p = sub.add_parser("put"); p.add_argument("local"); p.add_argument("remote")
    c = sub.add_parser("cmds"); c.add_argument("file"); c.add_argument("--wait", type=float, default=4)
    a = ap.parse_args()
    s = open_port(a.port)
    try:
        if a.op == "run":
            run(s, a.cmd, a.wait)
        elif a.op == "put":
            put(s, a.local, a.remote)
        else:
            for line in open(a.file, encoding="utf-8"):
                if line.strip():
                    run(s, line.rstrip("\n"), a.wait)
    finally:
        s.close()


if __name__ == "__main__":
    main()
