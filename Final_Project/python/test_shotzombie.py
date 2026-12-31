"""Unit tests for the ShotZombie rules and the board line protocol.
Run:  python -m unittest test_shotzombie -v
"""
import random
import socket
import threading
import time
import unittest

from shotzombie import ZombieGame, TcpLink, LANES


class GameRules(unittest.TestCase):
    def setUp(self):
        self.g = ZombieGame(rows=6, duration=30.0, lock_time=0.5, rng=random.Random(42))
        self.g.start(now=100.0)

    def test_initial_state(self):
        self.assertEqual(self.g.state, "play")
        self.assertEqual(len(self.g.zombies), 6)
        self.assertTrue(all(0 <= z["lane"] < LANES for z in self.g.zombies))
        self.assertAlmostEqual(self.g.time_left(100.0), 30.0)

    def test_correct_lane_kills_bottom_zombie(self):
        second = self.g.zombies[1]
        self.assertEqual(self.g.shoot(self.g.target_lane, 101.0), "kill")
        self.assertEqual(self.g.kills, 1)
        self.assertIs(self.g.zombies[0], second)           # stack moved down
        self.assertEqual(len(self.g.zombies), 6)           # new one spawned on top

    def test_wrong_lane_locks_for_half_second(self):
        wrong = (self.g.target_lane + 1) % LANES
        target = self.g.target_lane
        self.assertEqual(self.g.shoot(wrong, 101.0), "miss")
        self.assertEqual(self.g.misses, 1)
        self.assertEqual(self.g.target_lane, target)       # zombie still there
        self.assertEqual(self.g.shoot(target, 101.3), "locked")
        self.assertEqual(self.g.shoot(target, 101.49), "locked")
        self.assertEqual(self.g.kills, 0)
        self.assertEqual(self.g.shoot(target, 101.51), "kill")

    def test_game_ends_after_30_seconds(self):
        for i in range(10):
            self.g.shoot(self.g.target_lane, 101.0 + i * 0.1)
        self.assertFalse(self.g.update(129.9))
        self.assertTrue(self.g.update(130.0))
        self.assertEqual(self.g.state, "over")
        self.assertEqual(self.g.shoot(0, 130.1), "ignored")
        self.assertEqual(self.g.kills, 10)

    def test_shot_after_deadline_does_not_count(self):
        self.assertEqual(self.g.shoot(self.g.target_lane, 130.5), "ignored")
        self.assertEqual(self.g.kills, 0)


class FakeBoard(threading.Thread):
    """Mimics zombie_bridge: sends HELLO + BTN lines, records received commands."""

    def __init__(self):
        super().__init__(daemon=True)
        self.srv = socket.socket()
        self.srv.bind(("127.0.0.1", 0))
        self.srv.listen(1)
        self.port = self.srv.getsockname()[1]
        self.commands = []

    def run(self):
        c, _ = self.srv.accept()
        c.sendall(b"HELLO SHOTZOMBIE 1\nBTN 2 100\r\nGARBAGE\nBTN 0 150\nBTN 7 1\n")
        buf = b""
        c.settimeout(2)
        try:
            while True:
                d = c.recv(256)
                if not d:
                    break
                buf += d
                self.commands = buf.decode().split()
        except OSError:
            pass


class Protocol(unittest.TestCase):
    def test_tcp_link(self):
        fb = FakeBoard()
        fb.start()
        link = TcpLink("127.0.0.1", fb.port)
        link.start()
        lanes = []
        t0 = time.time()
        while len(lanes) < 2 and time.time() - t0 < 3:
            try:
                lanes.append(link.events.get(timeout=0.1))
            except Exception:
                pass
        self.assertEqual(lanes, [2, 0])                    # invalid lane 7 dropped
        self.assertTrue(link.hello)
        link.send("LOCK 500")
        time.sleep(0.3)
        self.assertIn("START", fb.commands)
        self.assertIn("LOCK", fb.commands)
        self.assertIn("500", fb.commands)
        link.close()


if __name__ == "__main__":
    unittest.main()
