# 05 — Troubleshooting

This section lists common issues and how to resolve them when setting up SO101 teleoperation over Ethernet.

---

## A) `ser2net` service not found

On the Pi, if `systemctl` reports that `ser2net.service` is not found:

```bash
sudo apt update
sudo apt install -y ser2net
systemctl list-unit-files | grep -i ser2net
```

Once installed, enable and start it:

```bash
sudo systemctl enable --now ser2net
```

---

## B) Pi not listening on the TCP port

On the Pi:

```bash
sudo systemctl status ser2net --no-pager
ss -lntp | grep 15000
```

If nothing is listening on port 15000:

- Double‑check that the entry in `/etc/ser2net.yaml` is correct and saved.
- Ensure `/dev/follower` exists and the user has dialout permissions.
- Restart the service:

  ```bash
  sudo systemctl restart ser2net
  ```

---

## C) Laptop cannot reach Pi port

On the laptop:

```bash
nc -vz 192.168.10.86 15000
```

If `connection refused` or `timed out` appears:

- Check that the Pi’s IP address and port are correct.
- Verify that the router allows traffic between devices (AP/client isolation disabled).
- Confirm the Pi is connected via Ethernet and has the correct IP.

---

## D) LeRobot error: `found motor list {}`

If LeRobot logs show a message such as:

```
RuntimeError: FeetechMotorsBus motor check failed on port '/dev/ttyFOLLOWER':
Found motors: {}
```

The handshake could not find any motors. Possible causes and solutions:

1. **socat not running**: Ensure the socat process is active and `/dev/ttyFOLLOWER` exists.
2. **ser2net not listening**: Confirm the Pi is listening on port 15000 (`ss -lntp | grep 15000`).
3. **Baud rate mismatch**: If the follower uses a different bus speed, update `1000000n81` in `/etc/ser2net.yaml` to the correct setting (e.g. `115200n81`), then restart ser2net.
4. **Permissions**: Ensure the Pi user belongs to the `dialout` group and the device file has correct permissions.

---

## E) Serial device names swap after replug

If the follower or leader device appears as `/dev/ttyACM1` or another name after replugging, create udev rules to assign persistent symlinks. Example rules in `/etc/udev/rules.d/99-so101.rules`:

```sh
SUBSYSTEM=="tty", ATTRS{serial}=="<leader_serial>", SYMLINK+="leader"
SUBSYSTEM=="tty", ATTRS{serial}=="<follower_serial>", SYMLINK+="follower"
```

Replace `<leader_serial>` and `<follower_serial>` with the serial numbers from:

```bash
udevadm info -q property -n /dev/ttyACM0 | grep ID_SERIAL
```

Reload rules:

```bash
sudo udevadm control --reload-rules
sudo udevadm trigger
```

---

## F) SSH “Permission denied (publickey)”

If SSH to the Pi fails because of key authentication:

1. On the laptop, generate a key if it doesn’t exist:

   ```bash
   ssh-keygen -t ed25519
   cat ~/.ssh/id_ed25519.pub
   ```

2. On the Pi, add this key to `~/.ssh/authorized_keys` for the `ubuntu` user:

   ```bash
   mkdir -p ~/.ssh && chmod 700 ~/.ssh
   nano ~/.ssh/authorized_keys
   # Paste the key on a single line
   chmod 600 ~/.ssh/authorized_keys
   ```

3. Ensure proper permissions on the SSH directory and files; otherwise, OpenSSH will refuse to use them.