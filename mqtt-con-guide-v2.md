# 📡 MQTT Client Guide v2

> **Overview**: Using `mosquitto_sub` (listen) and `mosquitto_pub` (send) for exam tasks

---

## 🎯 Command Template

```bash
mosquitto_sub -h <BROKER_IP> -t <TOPIC_NAME> -v
```

| Flag | Purpose |
|------|---------|
| `-h` | Host (broker IP address) |
| `-t` | Topic (the "channel" to monitor) |
| `-v` | Verbose mode *(shows topic + message)* |

---

## 📍 Exam Scenarios

### Scenario A: Public Broker (Internet)

```bash
mosquitto_sub -h 84.54.75.249 -t "exam/student150" -v
```

### Scenario B: VPN Broker (Internal) — *Most likely*

```bash
mosquitto_sub -h 172.16.25.250 -t "exam/#" -v
```

> [!NOTE]
> The `#` wildcard shows **all messages** under the "exam" category

---

## 🧪 Test It Yourself (Before Exam)

Test your client using the public test broker:

```
┌─────────────────────────────────────┐
│  TERMINAL 1 (Subscriber)            │
├─────────────────────────────────────┤
│  mosquitto_sub -h test.mosquitto.org│
│    -t "my/test/topic" -v            │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│  TERMINAL 2 (Publisher)             │
├─────────────────────────────────────┤
│  mosquitto_pub -h test.mosquitto.org│
│    -t "my/test/topic"               │
│    -m "Hello from d.eshnazarov"     │
└─────────────────────────────────────┘
```

✅ **Success**: Message appears in Terminal 1 = Your MQTT client works!

---

## 📸 Screenshot Command (Task 1 - 2 pts)

```bash
# Connect to teacher's VPN broker and listen for everything
mosquitto_sub -h 172.16.25.250 -t "#" -v
```

**What to capture:**
- Topic name
- Message content
- Timestamp (visible in terminal)