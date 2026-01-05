#!/bin/bash
# ============================================
# UFW Firewall Setup Script
# Run with: sudo bash setup_firewall.sh
# ============================================

set -e

echo "=========================================="
echo "  UFW Firewall Configuration Script"
echo "=========================================="

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    echo "Please run as root (use sudo)"
    exit 1
fi

# Reset UFW to default (optional - uncomment if needed)
# ufw --force reset

echo "[*] Allowing SSH (port 22)..."
ufw allow 22/tcp comment 'SSH'

echo "[*] Allowing HTTP (port 80)..."
ufw allow 80/tcp comment 'HTTP - Nginx Proxy Manager'

echo "[*] Allowing HTTPS (port 443)..."
ufw allow 443/tcp comment 'HTTPS - Nginx Proxy Manager'

echo "[*] Allowing Nginx Proxy Manager Admin (port 81)..."
ufw allow 81/tcp comment 'Nginx Proxy Manager Admin UI'

echo "[*] Allowing Nextcloud (port 8080)..."
ufw allow 8080/tcp comment 'Nextcloud'

echo "[*] Allowing Moodle (port 8081)..."
ufw allow 8081/tcp comment 'Moodle LMS'

echo "[*] Allowing OrangeHRM (port 8082)..."
ufw allow 8082/tcp comment 'OrangeHRM'

echo "[*] Allowing Jenkins (port 8083)..."
ufw allow 8083/tcp comment 'Jenkins CI/CD'

echo "[*] Allowing Jenkins Agent (port 50000)..."
ufw allow 50000/tcp comment 'Jenkins Agent'

# Enable UFW
echo "[*] Enabling UFW..."
ufw --force enable

echo ""
echo "=========================================="
echo "  Firewall Configuration Complete!"
echo "=========================================="
ufw status verbose
