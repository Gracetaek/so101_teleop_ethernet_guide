# 01 — Network and IP checks

Ensure the laptop and Raspberry Pi are on the **same subnet** and can communicate over Ethernet.

---

## Target LAN

- Router gateway: `192.168.10.1`
- Pi and laptop must reside in the `192.168.10.x` subnet (adjust as needed).

---

## On Raspberry Pi

Run:

```bash
ip a
ip route
ping -c 3 192.168.10.1   # router gateway example
```

Expected output:

- `eth0` reports an address such as `inet 192.168.10.xxx/24`.
- The default route includes `default via 192.168.10.1 dev eth0`.
- Ping replies from the router confirm network connectivity.

---

## On Laptop

Run:

```bash
ping -c 3 192.168.10.86  # Pi IP example
ssh ubuntu@192.168.10.86  # test SSH access
```

---

## IP stability (recommended)

To prevent the Pi from changing IP addresses between reboots, set a **DHCP reservation** in your router for both Ethernet and Wi‑Fi MAC addresses. Reserve the Pi’s Ethernet MAC to `192.168.10.86` and, for Phase 3, reserve the Pi’s Wi‑Fi MAC to a stable IP.

---

## Router settings checklist

- Disable **AP/client isolation** (otherwise laptop cannot talk to the Pi).  
- Avoid IP conflicts; ensure the laptop and Pi do not share the same address.