# 🔒 WireGuard Connection & IP Registration Guide

---

## 🌐 Server Credentials

| Field | Value |
|-------|-------|
| **WinBox Host** | `students.millatumidi.uz` or `84.54.75.249` |
| **Login** | `students` |
| **Password** | `students_2025` |

---

## 📋 Step 1: Find an Available IP

Before setting up your VM, find an unused IP address.

1. **Open WinBox** → Connect to `84.54.75.249`
2. Navigate to **WireGuard** → **Peers** tab
3. Check the **Allowed Address** column (e.g., `172.16.25.120/32`)
4. Pick an **unused number** → This becomes your **Assigned IP**

```
Example: If .120 is taken → Use 172.16.25.121
```

---

## 📝 Step 2: Register Your VM (WinBox)

### 2.1 Get Your Public Key

On your Ubuntu VM:
```bash
cat /etc/wireguard/publickey
```

### 2.2 Create Peer in WinBox

Click **➕ (Blue Plus)** in the Peers tab and fill in:

| Field | Value |
|-------|-------|
| **Interface** | `wireguard1` |
| **Public Key** | *Paste from your VM* |
| **Allowed Address** | `172.16.25.XXX/32` *(your picked IP)* |
| **Persistent Keepalive** | `00:00:25` |

Click **Apply** → **OK**

---

## ⚙️ Step 3: Configure Your VM

Edit the WireGuard config:
```bash
sudo nano /etc/wireguard/wg0.conf
```

Paste the following (replace placeholders):

```ini
[Interface]
# Your secret Private Key from VM
PrivateKey = <YOUR_PRIVATE_KEY>
# The IP you picked in WinBox (use /24 here)
Address = 172.16.25.XXX/24

[Peer]
# Teacher's Public Key (from project file)
PublicKey = sXvvxs+DxqdhLWcpqeAt4P61MwdivM9qYvdHpdyiyAY=
# Teacher's Public IP and Port
Endpoint = 84.54.75.249:25000
# Network range to route through tunnel
AllowedIPs = 172.16.25.0/24
# Keep connection alive
PersistentKeepalive = 25
```

---

## ✅ Step 4: Activate & Verify

```bash
# Start the tunnel
sudo wg-quick up wg0

# Verify handshake (look for "latest handshake")
sudo wg show

# Test connectivity
ping 172.16.25.250
```

> [!TIP]
> If you get a ping reply, your connection is **fully active**! 🎉

---

## 🔑 Key Placement Summary

```
┌──────────────────────────────────────────────────────┐
│                    KEY LOCATIONS                     │
├──────────────────────────────────────────────────────┤
│  YOUR Private Key  →  Your VM (Interface section)   │
│  YOUR Public Key   →  WinBox (Peers section)        │
│  TEACHER's Public  →  Your VM (Peer section)        │
└──────────────────────────────────────────────────────┘
```