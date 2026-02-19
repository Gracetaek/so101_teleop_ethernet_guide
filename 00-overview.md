# 00 — Overview

## Goal

Teleoperate:

- **Leader arm** connected to **laptop** via USB.
- **Follower arm** connected to **Raspberry Pi** via USB.
- Laptop and Pi connected via **Ethernet LAN**.

LeRobot runs on the laptop and communicates with:

- the leader via a local serial port;
- the follower via a *virtual serial port* that forwards over TCP.

---

## Architecture

```
Leader Arm (USB) -> Laptop (LeRobot) -> TCP -> Raspberry Pi (ser2net) -> Follower Arm (USB)
                      |
                      └─> socat creates /dev/ttyFOLLOWER (virtual serial)
```

### Components

- **ser2net (Pi)**: exposes the follower’s serial device over TCP.
- **socat (Laptop)**: connects to that TCP port and creates `/dev/ttyFOLLOWER`.
- **LeRobot (Laptop)**: uses `/dev/ttyFOLLOWER` as the follower port.

---

## Why this method

- Works even if LeRobot has no dedicated “network follower receiver”.
- Requires minimal changes to your existing LeRobot teleop command.
- Provides stable, predictable behaviour over Ethernet.
- Can be extended to Wi‑Fi later (Phases 2 and 3).