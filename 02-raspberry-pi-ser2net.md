# 02 — Raspberry Pi: expose the follower serial port via TCP

Configure the Raspberry Pi to serve the follower’s USB serial interface over TCP using **ser2net**. This allows the laptop to access the follower as if it were a local serial port.

---

## 2.1 Verify follower USB device

1. Connect the follower arm to the Pi via USB.
2. On the Pi, check the device name:

   ```bash
   ls -l /dev/ttyACM*
   ```

   On many systems the follower appears as `/dev/ttyACM0`. For stability across reboots and hot‑plugging, create a udev rule to symlink this to `/dev/follower`.
3. Confirm the symlink:

   ```bash
   ls -l /dev/follower
   ```

4. Ensure your user (e.g. `ubuntu`) belongs to the **dialout** group:

   ```bash
   groups
   # If dialout is missing:
   sudo usermod -aG dialout $(whoami)
   # Then log out and log back in.
   ```

---

## 2.2 Install ser2net

```bash
sudo apt update
sudo apt install -y ser2net
```

Confirm the service exists:

```bash
systemctl list-unit-files | grep -i ser2net
```

---

## 2.3 Configure ser2net (Ubuntu 24.04 uses YAML)

1. Open the YAML configuration file:

   ```bash
   sudo nano /etc/ser2net.yaml
   ```

2. Add the following connection entry. Adjust the port number and baud rate as needed.

   ```yaml
   connection: &follower
     accepter: tcp,15000
     enable: on
     options:
       kickolduser: true
     connector: serialdev,/dev/follower,1000000n81,local
   ```

   - **Port** `15000` may be changed to any free port (1024–65535).  
   - **Baud** `1000000n81` matches the common Feetech servo bus speed for SO101. If your follower uses a different baud rate (e.g. 115200), update accordingly.
3. Save the file and exit.

4. Restart and enable the service:

   ```bash
   sudo systemctl enable --now ser2net
   sudo systemctl restart ser2net
   ```

5. Verify it is listening on the chosen port:

   ```bash
   ss -lntp | grep 15000
   ```

---

## 2.4 Optional: check reachability from laptop

From the laptop, verify that the port is reachable:

```bash
nc -vz 192.168.10.86 15000
```

This should report `succeeded` or `open`, confirming that the laptop can connect to the Pi’s ser2net service.