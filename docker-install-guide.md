# Ubuntu Docker Multi-Service Deployment

Deploy Nginx Proxy Manager, Nextcloud, Moodle, OrangeHRM, and Jenkins using Docker Compose.

## Prerequisites

```bash
# Install Docker
curl -fsSL https://get.docker.com | sh
sudo usermod -aG docker $USER

# Install Docker Compose
sudo apt install docker-compose-plugin -y

# Install UFW (if not present)
sudo apt install ufw -y
```

## Quick Start

### 1. Configure Firewall
```bash
sudo bash setup_firewall.sh
```

### 2. Start All Services
```bash
docker compose up -d
```

### 3. Configure Telegram Bot (for notifications)

1. Create a bot via [@BotFather](https://t.me/BotFather) on Telegram
2. Get your Chat ID by messaging [@userinfobot](https://t.me/userinfobot)
3. Edit `check_status.sh` and update:
   ```bash
   TELEGRAM_BOT_TOKEN="your_bot_token"
   TELEGRAM_CHAT_ID="your_chat_id"
   ```

### 4. Run Status Check
```bash
chmod +x check_status.sh
./check_status.sh
```

## Service URLs

| Service | URL | Default Credentials |
|---------|-----|---------------------|
| NPM Admin | http://server-ip:81 | admin@example.com / changeme |
| Nextcloud | http://server-ip:8080 | Setup on first access |
| Moodle | http://server-ip:8081 | admin / Admin123! |
| OrangeHRM | http://server-ip:8082 | Setup on first access |
| Jenkins | http://server-ip:8083 | Initial password in logs |

## Get Jenkins Initial Password

```bash
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

## Useful Commands

```bash
# View container status
docker compose ps

# View logs
docker compose logs -f [service_name]

# Stop all services
docker compose down

# Restart a service
docker compose restart [service_name]

# Remove all data (CAUTION!)
docker compose down -v
```

## Firewall Ports

| Port | Service |
|------|---------|
| 22 | SSH |
| 80 | HTTP |
| 443 | HTTPS |
| 81 | NPM Admin |
| 8080 | Nextcloud |
| 8081 | Moodle |
| 8082 | OrangeHRM |
| 8083 | Jenkins |
| 50000 | Jenkins Agent |
