# 04 — Run LeRobot teleop (Laptop)

Use LeRobot’s teleoperation tool on the laptop. The leader arm remains connected to the laptop via USB, while the follower arm is accessed through the virtual serial port `/dev/ttyFOLLOWER` created by socat.

---

## 4.1 Confirm leader device path

It is best to create a stable symlink for the leader arm on the laptop, such as `/dev/leader`, using udev rules. Alternatively, note the raw device path (`/dev/ttyACM1` or similar). Check with:

```bash
ls -l /dev/leader
```

---

## 4.2 Run teleoperation

With `ser2net` and `socat` both running, start LeRobot’s teleop session:

```bash
lerobot-teleoperate \
  --robot.type=so101_follower \
  --robot.port=/dev/ttyFOLLOWER \
  --robot.id=follower \
  --teleop.type=so101_leader \
  --teleop.port=/dev/leader \
  --teleop.id=leader
```

Explanation:

| Flag | Meaning |
|---|---|
| `--robot.type=so101_follower` | Use the SO101 follower robot driver. |
| `--robot.port=/dev/ttyFOLLOWER` | Connect to the virtual serial port created by socat. |
| `--robot.id=follower` | Assign a unique ID to the follower. |
| `--teleop.type=so101_leader` | Use the SO101 leader input device. |
| `--teleop.port=/dev/leader` | Serial port for the leader arm (symlink recommended). |
| `--teleop.id=leader` | Assign a unique ID to the leader. |

---

## 4.3 Correct run order (important)

1. On the Raspberry Pi, ensure `ser2net` is running and listening on port 15000.
2. On the laptop, start `socat` to create `/dev/ttyFOLLOWER`.
3. On the laptop, run `lerobot-teleoperate` as shown above.

If you launch teleop before socat, the follower connection will fail. Always verify that `/dev/ttyFOLLOWER` exists and that the `socat` process is active before starting teleop.