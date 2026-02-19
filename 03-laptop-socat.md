# 03 — Laptop: create a virtual follower serial device (socat)

Use **socat** on the laptop to create a local virtual serial device that forwards data to the Pi’s ser2net port. This allows LeRobot to open the follower port as if it were directly attached to the laptop.

---

## 3.1 Install socat

```bash
sudo apt update
sudo apt install -y socat
```

(Optional) Install `netcat` for port testing:

```bash
sudo apt install -y netcat-openbsd
```

---

## 3.2 Confirm Pi port is reachable (optional but recommended)

Before creating the virtual serial port, verify that the Pi’s ser2net port is reachable from the laptop:

```bash
nc -vz 192.168.10.86 15000
```

If this reports `succeeded` or `open`, the laptop can connect to the Pi on port 15000.

---

## 3.3 Start socat (leave it running)

Run the following command in its own terminal window. It must remain active while teleoperating.

```bash
sudo socat -d -d \
  PTY,link=/dev/ttyFOLLOWER,raw,echo=0,mode=666 \
  TCP:192.168.10.86:15000
```

- `PTY,link=/dev/ttyFOLLOWER` creates a pseudo‑terminal device at `/dev/ttyFOLLOWER` with permissive permissions (`mode=666`).
- `TCP:192.168.10.86:15000` connects the virtual port to the Pi’s ser2net TCP port.
- The `-d -d` flags output debugging messages that confirm the connection status.

Verify that `/dev/ttyFOLLOWER` exists:

```bash
ls -l /dev/ttyFOLLOWER
```

---

## 3.4 Notes

- Keep the socat terminal open while teleoperating. Closing it will drop the follower connection.
- If you change the Pi’s IP address or port, update the socat command accordingly.