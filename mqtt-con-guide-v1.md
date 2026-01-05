# 🔌 MQTT Client Connection Guide

> **Purpose**: Connect to the exam MQTT broker and receive messages from the teacher (Task 1 - 2 pts)

---

## 📋 Quick Reference

| Flag | Name | Description |
|------|------|-------------|
| `-h` | Host | IP address of the MQTT broker |
| `-t` | Topic | The "channel" to listen to |
| `-v` | Verbose | Shows topic name with message *(required for screenshots)* |
| `-u` | Username | Auth username (if required) |
| `-P` | Password | Auth password (capital P!) |

---

## 🚀 Step 1: Connect to the Exam Broker

Once WireGuard tunnel is active, open a terminal and run:

```bash
# Listen to a specific exam topic
mosquitto_sub -h 172.16.25.250 -t "exam/student150" -v

# OR: Listen to ALL topics (wildcard #)
mosquitto_sub -h 172.16.25.250 -t "#" -v
```

> [!TIP]
> Keep this terminal open! It stays blank until the teacher sends a message.

---

## 🔐 Step 2: With Authentication (If Required)

If the teacher provides credentials:

```bash
mosquitto_sub -h 172.16.25.250 -t "#" -u "your_username" -P "your_password" -v
```

---

## 📸 Step 3: Capture Proof

To earn your **2 points**:

1. ⏳ Wait for the teacher to send a test message
2. 📷 Screenshot the terminal showing:
   - **Topic Name**
   - **Message Content**

---

## ⚠️ Troubleshooting

| Problem | Solution |
|---------|----------|
| **Connection Refused** | WireGuard tunnel is down. Run: `ping 172.16.25.250` |
| **Command Not Found** | Install client: `sudo apt update && sudo apt install mosquitto-clients -y` |