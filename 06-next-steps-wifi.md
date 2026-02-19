# 06 — Next steps: Ethernet → Wi‑Fi migration

After successfully teleoperating over Ethernet, you can move to partial or full Wi‑Fi while keeping the same serial‑over‑TCP workflow. Only the network medium changes; ser2net, socat and LeRobot commands remain the same.

---

## Phase 2 — Hybrid

- Laptop: connect to the dedicated arms router via **Wi‑Fi**.
- Raspberry Pi: remain connected via **Ethernet**.

Everything else stays the same:

1. `ser2net` on the Pi exposes `/dev/follower` on port 15000.
2. The laptop uses `socat` to create `/dev/ttyFOLLOWER` and forwards to the Pi IP.
3. Run LeRobot teleop as usual.

---

## Phase 3 — Full Wi‑Fi

- Laptop: Wi‑Fi to the router.
- Raspberry Pi: Wi‑Fi to the router (unplug Ethernet).

### Recommendations for full Wi‑Fi

1. **DHCP reservation** for the Pi’s Wi‑Fi MAC. Ensure the Pi retains its IP when switching from Ethernet to Wi‑Fi.  
2. **Check network quality** before teleoperation:

   ```bash
   ping -i 0.2 -c 200 <pi_ip>
   ```

   Ideally there should be **0% packet loss** and minimal jitter. Lower command rates (20–30 Hz) and motion smoothing can help mitigate occasional Wi‑Fi jitter.
3. **Watchdog timeout**: implement a timeout in your control loop so that, if no packets arrive within a certain timeframe, the follower enters a safe state (e.g. disables torque or stops movement). This prevents runaway motion if Wi‑Fi drops.

---

## Security note

The serial‑over‑TCP method described here is intended for a trusted local network. If you wish to operate over an insecure network, consider tunnelling the TCP connection through SSH or a VPN to add encryption and authentication.