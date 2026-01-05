<p align="center">
  <img src="https://skillicons.dev/icons?i=linux,ubuntu,docker,nginx,jenkins" alt="Tech Stack" />
</p>

<h1 align="center">🐧 Unix Systems Administration & Programming</h1>
<h3 align="center">Final Year Project - December 2026</h3>

<p align="center">
  <strong>Course:</strong> Unix Systems Administration and Programming (Linux)<br/>
  <strong>Project Period:</strong> December 15 - 20, 2026 (GMT+5)
</p>

---

## 📋 Project Overview

This repository contains all configuration files, scripts, and documentation for the **Final Year Project Test** covering:

- ⚙️ Ubuntu Server 24.04 Autoinstall Configuration
- 🔒 WireGuard VPN Client Setup
- 📡 MQTT Client Configuration
- 🐳 Docker Multi-Service Deployment
- 🤖 Telegram Bot Notifications

---

## 🎯 Task Breakdown

### General Tasks (10 pts)

| # | Task | Points | Status |
|---|------|--------|--------|
| 1 | Generate autoinstall script for Ubuntu 24.04 (SSH key, grub, meta-data, xorriso) | 6 | ⬜ |
| 2 | Set hostname to mask: `n.surname` (e.g., `a.takhirov`) | 1 | ⬜ |
| 3 | Install & connect WireGuard client | 1 | ⬜ |
| 4 | Install MQTT client & connect to topics | 2 | ⬜ |

### Individual Tasks (15 pts)

| # | Task | Points | Status |
|---|------|--------|--------|
| 1 | Configure UFW firewall ports (TCP) | 1 | ✅ |
| 2 | Install Nginx Proxy Manager | 3 | ✅ |
| 3 | Install Nextcloud | 2 | ✅ |
| 4 | Install Moodle | 2 | ✅ |
| 5 | Install OrangeHRM | 2 | ✅ |
| 6 | Install Jenkins | 2 | ✅ |
| 7 | Create Telegram notification bot | 3 | ✅ |

### Documentation (5 pts)

| # | Task | Points | Status |
|---|------|--------|--------|
| 1 | Complete documentation per provided mask | 5 | ⬜ |

---

## 🛠️ Technology Stack

### Core Technologies
<p align="center">
  <img src="https://skillicons.dev/icons?i=linux,ubuntu,bash,docker,nginx,jenkins,mysql" alt="Core Stack" />
</p>

### Application & Tools
<p align="center">
  <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/wireguard.png" width="48" title="WireGuard"/>
  &nbsp;&nbsp;
  <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/mqtt.png" width="48" title="MQTT"/>
  &nbsp;&nbsp;
  <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/nextcloud.png" width="100" title="Nextcloud"/>
  &nbsp;&nbsp;
  <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/moodle.png" width="60" title="Moodle"/>
  &nbsp;&nbsp;
  <img src="https://cdn.brandfetch.io/id3MWd59Uv/w/820/h/207/theme/dark/logo.png?c=1bxid64Mup7aczewSAYMX&t=1761691487948" width="180" title="OrangeHRM"/>
  &nbsp;&nbsp;
  <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/telegram.png" width="48" title="Telegram"/>
  &nbsp;&nbsp;
  <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/nginx-proxy-manager.png" width="48" title="Nginx Proxy Manager"/>
  &nbsp;&nbsp;
  <img src="https://e7.pngegg.com/pngimages/651/667/png-clipart-mikrotik-routeros-computer-icons-mikrotik-routeros-computer-network-graphical-user-interface-thumbnail.png" width="48" title="MikroTik WinBox"/>
</p>

### Services Overview

| Logo | Service | Description | Port |
|:----:|---------|-------------|------|
| <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/nginx-proxy-manager.png" width="24"/> | **Nginx Proxy Manager** | Reverse Proxy & SSL | 80, 443, 81 |
| <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/nextcloud.png" width="24"/> | **Nextcloud** | File Sharing & Collaboration | 8080 |
| <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/moodle.png" width="24"/> | **Moodle** | Learning Management System | 8081 |
| <img src="https://cdn.brandfetch.io/id3MWd59Uv/w/400/h/400/theme/dark/icon.jpeg?c=1dxbfHSJFAPEGdCLU4o5B" width="24"/> | **OrangeHRM** | HR Management | 8082 |
| <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/jenkins.png" width="24"/> | **Jenkins** | CI/CD Automation | 8083 |
| <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/wireguard.png" width="24"/> | **WireGuard** | VPN Client | - |
| <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/mqtt.png" width="24"/> | **MQTT** | Message Protocol | - |
| <img src="https://cdn.jsdelivr.net/gh/walkxcode/dashboard-icons/png/telegram.png" width="24"/> | **Telegram Bot** | Status Notifications | - |

---

## 📁 Repository Structure

```
📦 unix-final-project
├── 📄 docker-compose.yml        # All Docker services
├── 📄 docker-install-guide.md   # Docker deployment instructions
├── 🔧 setup_firewall.sh         # UFW firewall configuration
├── 🔧 check_status.sh           # Status check + Telegram notification
├── 📄 wireguard-con-guide.md    # WireGuard setup guide
├── 📄 mqtt-con-guide-v1.md      # MQTT basic guide
├── 📄 mqtt-con-guide-v2.md      # MQTT advanced guide
└── 📄 README.md                 # This file
```

---

## 🚀 Quick Start

### 1️⃣ WireGuard VPN Setup
```bash
# See: wireguard-con-guide.md for detailed steps
sudo wg-quick up wg0
ping 172.16.25.250
```

### 2️⃣ Firewall Configuration
```bash
sudo bash setup_firewall.sh
```

### 3️⃣ Deploy Docker Services
```bash
docker compose up -d
```

### 4️⃣ Verify & Notify
```bash
# Edit check_status.sh with your Telegram credentials first
./check_status.sh
```

---

## 🔐 WireGuard Server Details

| Property | Value |
|----------|-------|
| **Web Access** | `students.millatumidi.uz` |
| **Login** | `students` |
| **Password** | `students_2025` |
| **Endpoint** | `84.54.75.249:25000` |
| **Server Public Key** | `sXvvxs+DxqdhLWcpqeAt4P61MwdivM9qYvdHpdyiyAY=` |
| **Test Connectivity** | `ping 172.16.25.250` |

---

## 🌐 Service Access URLs

After deployment, access services at:

| Service | URL | Default Credentials |
|---------|-----|---------------------|
| 🔀 NPM Admin | `http://<server-ip>:81` | `admin@example.com` / `changeme` |
| ☁️ Nextcloud | `http://<server-ip>:8080` | *Setup on first access* |
| 📚 Moodle | `http://<server-ip>:8081` | `admin` / `Admin123!` |
| 👥 OrangeHRM | `http://<server-ip>:8082` | *Setup on first access* |
| ⚙️ Jenkins | `http://<server-ip>:8083` | *See initial password below* |

**Get Jenkins Initial Password:**
```bash
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

---

## 📚 Documentation Files

| File | Purpose |
|------|---------|
| [docker-install-guide.md](docker-install-guide.md) | Docker Compose deployment guide |
| [wireguard-con-guide.md](wireguard-con-guide.md) | WireGuard VPN client setup |
| [mqtt-con-guide-v1.md](mqtt-con-guide-v1.md) | MQTT subscriber basics |
| [mqtt-con-guide-v2.md](mqtt-con-guide-v2.md) | MQTT testing & scenarios |

---

## ⏰ Project Timeline

```
📅 Start:    December 15, 2026 @ 9:30 AM (GMT+5)
📅 Deadline: December 20, 2026 @ 5:00 PM (GMT+5)
⚠️ Late Penalty: -2 pts per hour
```

---

## 📝 Submission Requirements

- [ ] All evidence uploaded to **Moodle**
- [ ] File formats: `txt`, `jpg`, `jpeg`
- [ ] All files in **compressed ZIP**

---

<p align="center">
  <strong>Made with ❤️ for Unix Systems Administration Course</strong><br/>
  <sub>Final Year Project 2026</sub>
</p>

