#!/bin/bash
# ============================================
# Status Check & Telegram Notification Script
# ============================================

# ==========================================
# CONFIGURATION - UPDATE THESE VALUES
# ==========================================
TELEGRAM_BOT_TOKEN="YOUR_BOT_TOKEN_HERE"
TELEGRAM_CHAT_ID="YOUR_CHAT_ID_HERE"
# ==========================================

# Colors for terminal output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Get current timestamp
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
HOSTNAME=$(hostname)

echo -e "${YELLOW}=========================================="
echo "  Docker & Firewall Status Check"
echo "  Time: $TIMESTAMP"
echo -e "==========================================${NC}"

# ============================================
# CHECK DOCKER CONTAINERS
# ============================================
echo -e "\n${GREEN}[1/3] Checking Docker Containers...${NC}"

# Get container status
CONTAINER_STATUS=$(docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" 2>/dev/null)

if [ $? -ne 0 ]; then
    echo -e "${RED}Error: Docker is not running or not installed${NC}"
    CONTAINER_STATUS="Docker is not running or not installed"
    DOCKER_OK=false
else
    DOCKER_OK=true
    echo "$CONTAINER_STATUS"
fi

# Count running containers
RUNNING_COUNT=$(docker ps -q 2>/dev/null | wc -l)
TOTAL_COUNT=$(docker ps -aq 2>/dev/null | wc -l)

# List of expected containers
EXPECTED_CONTAINERS=("nginx-proxy-manager" "nextcloud" "moodle" "orangehrm" "jenkins" "db-nextcloud" "db-moodle" "db-hrm")

# Check each expected container
CONTAINER_REPORT=""
ALL_RUNNING=true

for container in "${EXPECTED_CONTAINERS[@]}"; do
    STATUS=$(docker inspect -f '{{.State.Status}}' "$container" 2>/dev/null)
    if [ "$STATUS" == "running" ]; then
        CONTAINER_REPORT+="✅ $container: Running\n"
    else
        CONTAINER_REPORT+="❌ $container: Not Running\n"
        ALL_RUNNING=false
    fi
done

echo -e "\nContainer Status Summary:"
echo -e "$CONTAINER_REPORT"

# ============================================
# CHECK UFW FIREWALL STATUS
# ============================================
echo -e "\n${GREEN}[2/3] Checking UFW Firewall Status...${NC}"

UFW_STATUS=$(sudo ufw status 2>/dev/null)

if [ $? -ne 0 ]; then
    echo -e "${RED}Error: Unable to get UFW status (need sudo?)${NC}"
    UFW_STATUS="Unable to get UFW status"
    UFW_OK=false
else
    UFW_OK=true
    echo "$UFW_STATUS"
fi

# Get allowed ports
UFW_RULES=$(sudo ufw status | grep -E "^[0-9]+" | head -20 2>/dev/null)

# ============================================
# PREPARE TELEGRAM MESSAGE
# ============================================
echo -e "\n${GREEN}[3/3] Preparing Telegram Notification...${NC}"

# Build the message
MESSAGE="🖥️ *Server Status Report*
━━━━━━━━━━━━━━━━━━━━
📅 *Time:* \`$TIMESTAMP\`
🏠 *Host:* \`$HOSTNAME\`

📦 *Docker Containers ($RUNNING_COUNT/$TOTAL_COUNT running):*
━━━━━━━━━━━━━━━━━━━━
$(echo -e "$CONTAINER_REPORT")

🔥 *UFW Firewall Status:*
━━━━━━━━━━━━━━━━━━━━
\`\`\`
$UFW_STATUS
\`\`\`

🌐 *Service URLs:*
━━━━━━━━━━━━━━━━━━━━
• NPM Admin: http://<server-ip>:81
• Nextcloud: http://<server-ip>:8080
• Moodle: http://<server-ip>:8081
• OrangeHRM: http://<server-ip>:8082
• Jenkins: http://<server-ip>:8083"

# Add overall status
if [ "$ALL_RUNNING" = true ] && [ "$UFW_OK" = true ]; then
    MESSAGE+="\n\n✅ *Overall Status: ALL SYSTEMS OPERATIONAL*"
else
    MESSAGE+="\n\n⚠️ *Overall Status: ATTENTION REQUIRED*"
fi

# ============================================
# SEND TO TELEGRAM
# ============================================

# Check if credentials are configured
if [ "$TELEGRAM_BOT_TOKEN" == "YOUR_BOT_TOKEN_HERE" ] || [ "$TELEGRAM_CHAT_ID" == "YOUR_CHAT_ID_HERE" ]; then
    echo -e "${YELLOW}Warning: Telegram credentials not configured!${NC}"
    echo "Please edit this script and set:"
    echo "  - TELEGRAM_BOT_TOKEN"
    echo "  - TELEGRAM_CHAT_ID"
    echo ""
    echo "Message that would be sent:"
    echo "----------------------------------------"
    echo -e "$MESSAGE"
    echo "----------------------------------------"
    exit 1
fi

# Send message via Telegram Bot API
TELEGRAM_API="https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage"

RESPONSE=$(curl -s -X POST "$TELEGRAM_API" \
    -d "chat_id=$TELEGRAM_CHAT_ID" \
    -d "text=$MESSAGE" \
    -d "parse_mode=Markdown" \
    -d "disable_web_page_preview=true")

# Check if message was sent successfully
if echo "$RESPONSE" | grep -q '"ok":true'; then
    echo -e "${GREEN}✅ Telegram notification sent successfully!${NC}"
else
    echo -e "${RED}❌ Failed to send Telegram notification${NC}"
    echo "Response: $RESPONSE"
    exit 1
fi

echo -e "\n${GREEN}=========================================="
echo "  Status Check Complete!"
echo -e "==========================================${NC}"
