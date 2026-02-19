# SO101 Teleop over Ethernet (Laptop ↔ Router ↔ Raspberry Pi)

This guide shows how to teleoperate an **SO101 follower arm** connected to a **Raspberry Pi 4 (USB)** using an **SO101 leader arm** connected to a **laptop (USB)** over a **wired Ethernet LAN**.

✅ LeRobot runs on the laptop  
✅ The follower serial device is tunnelled over TCP using **ser2net (Pi)** + **socat (laptop)**  
✅ The same workflow can later be used for Wi‑Fi (Phase 2/3)

---

## Architecture

```
Leader Arm (USB) -> Laptop (LeRobot) -> TCP -> Raspberry Pi (ser2net) -> Follower Arm (USB)
                      |
                      └─> socat creates /dev/ttyFOLLOWER (virtual serial)
```

---

## Quick Start (run order)

1. Configure the Raspberry Pi to expose `/dev/follower` on TCP port `15000` using **ser2net**.  
2. On the laptop, start **socat** to create the virtual serial device `/dev/ttyFOLLOWER`.  
3. On the laptop, run `lerobot-teleoperate` using `/dev/ttyFOLLOWER` as the follower port.

---

## Documentation

- [Overview](docs/00-overview.md)
- [Network and IP checks](docs/01-network-and-ip.md)
- [Raspberry Pi ser2net setup](docs/02-raspberry-pi-ser2net.md)
- [Laptop socat setup](docs/03-laptop-socat.md)
- [Run LeRobot teleop](docs/04-lerobot-teleop.md)
- [Troubleshooting](docs/05-troubleshooting.md)
- [Next steps: Wi‑Fi migration](docs/06-next-steps-wifi.md)

---

## Assumptions (edit as needed)

| Item | Value |
|---|---|
| Router gateway | `192.168.10.1` |
| Raspberry Pi IP (example) | `192.168.10.86` |
| Pi follower symlink | `/dev/follower` |
| Laptop leader symlink | `/dev/leader` |
| Laptop virtual follower device | `/dev/ttyFOLLOWER` |
| TCP port for ser2net | `15000` |

Update these in the docs if your setup differs.

---

## Security note

This workflow is intended for a **trusted LAN** (e.g. a dedicated “arms router”). Do **not** expose the ser2net TCP port to the public internet without proper encryption or authentication.