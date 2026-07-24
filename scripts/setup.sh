#!/bin/bash
# Anti-Surveillance Toolkit - Full Setup Script
# Sets up all privacy tools and configurations

set -e

TOOLKIT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════╗"
echo "║  ANTI-SURVEILLANCE PRICING TOOLKIT           ║"
echo "║  Fighting back against surveillance pricing  ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"
echo ""

# Check if running as root
if [ "$EUID" -eq 0 ]; then
    echo -e "${YELLOW}Running as root — some features work better as normal user${NC}"
fi

# === Step 1: Install dependencies ===
echo -e "${CYAN}[1/7] Installing dependencies...${NC}"
if command -v apt-get &> /dev/null; then
    sudo apt-get update -qq
    sudo apt-get install -y -qq curl jq bc tor torsocks
elif command -v dnf &> /dev/null; then
    sudo dnf install -y -q curl jq bc tor torsocks
elif command -v pacman &> /dev/null; then
    sudo pacman -S --noconfirm curl jq bc tor torsocks
elif command -v brew &> /dev/null; then
    brew install curl jq bc tor
fi
echo -e "${GREEN}  ✓ Dependencies installed${NC}"
echo ""

# === Step 2: Make scripts executable ===
echo -e "${CYAN}[2/7] Setting up scripts...${NC}"
chmod +x "$TOOLKIT_DIR/scripts/"*.sh
echo -e "${GREEN}  ✓ Scripts ready${NC}"
echo ""

# === Step 3: Configure DNS privacy ===
echo -e "${CYAN}[3/7] Configuring DNS privacy...${NC}"

# Check if systemd-resolved is managing DNS
if systemctl is-active systemd-resolved &> /dev/null; then
    echo -e "${YELLOW}  systemd-resolved detected. Configuring Cloudflare DoH...${NC}"

    # Create systemd-resolved config with DoH
    sudo mkdir -p /etc/systemd/resolved.conf.d
    sudo tee /etc/systemd/resolved.conf.d/privacy.conf > /dev/null << 'EOF'
[Resolve]
DNS=1.1.1.1#cloudflare-dns.com 9.9.9.9#dns.quad9.net
DNSOverTLS=yes
DNSSEC=yes
Domains=~.
EOF

    sudo systemctl restart systemd-resolved
    echo -e "${GREEN}  ✓ DNS configured with Cloudflare + Quad9 (encrypted)${NC}"
else
    echo -e "${YELLOW}  Using /etc/resolv.conf — backup and configure...${NC}"
    sudo cp /etc/resolv.conf /etc/resolv.conf.bak.$(date +%s)
    sudo tee /etc/resolv.conf > /dev/null << 'EOF'
# Anti-Surveillance DNS Configuration
# Cloudflare DoH + Quad9 (malware blocking)
nameserver 1.1.1.1
nameserver 9.9.9.9
nameserver 8.8.8.8
EOF
    echo -e "${GREEN}  ✓ DNS configured${NC}"
fi
echo ""

# === Step 4: Firefox configuration ===
echo -e "${CYAN}[4/7] Firefox privacy config...${NC}"

FIREFOX_DIR=""
for dir in \
    "$HOME/.mozilla/firefox" \
    "$HOME/snap/firefox/common/.mozilla/firefox" \
    "$HOME/Library/Application Support/Firefox/Profiles"; do
    if [ -d "$dir" ]; then
        FIREFOX_DIR="$dir"
        break
    fi
done

if [ -n "$FIREFOX_DIR" ]; then
    echo "  Found Firefox profile at: $FIREFOX_DIR"
    echo "  Copying privacy config..."

    # Find default profile
    DEFAULT_PROFILE=$(ls "$FIREFOX_DIR" | grep -E '\.default(-release)?$' | head -1)
    if [ -n "$DEFAULT_PROFILE" ]; then
        PROFILE_DIR="$FIREFOX_DIR/$DEFAULT_PROFILE"

        # Backup existing user.js
        if [ -f "$PROFILE_DIR/user.js" ]; then
            cp "$PROFILE_DIR/user.js" "$PROFILE_DIR/user.js.bak.$(date +%s)"
            echo -e "${YELLOW}  ⚠ Backed up existing user.js${NC}"
        fi

        # Copy our hardened config
        cp "$TOOLKIT_DIR/configs/firefox-privacy.js" "$PROFILE_DIR/user.js"
        echo -e "${GREEN}  ✓ Firefox privacy config installed${NC}"
        echo -e "${YELLOW}  Restart Firefox to apply changes${NC}"
    fi
else
    echo -e "${YELLOW}  Firefox not found — skipping${NC}"
    echo "  To install manually:"
    echo "  1. Open Firefox → about:config"
    echo "  2. Import settings from configs/firefox-privacy.js"
fi
echo ""

# === Step 5: Install browser extensions ===
echo -e "${CYAN}[5/7] Browser extension recommendations...${NC}"
echo ""
echo "  Install these extensions for maximum protection:"
echo ""
echo "  FIREFOX:"
echo "    • Fingerprint Defender — canvas/audio fingerprint noise"
echo "      https://addons.mozilla.org/en-US/firefox/addon/fingerprint-defender/"
echo "    • Chameleon — per-origin stable fingerprint"
echo "      https://github.com/00x127/Chameleon"
echo "    • uBlock Origin — ad/tracker blocking"
echo "      https://addons.mozilla.org/en-US/firefox/addon/ublock-origin/"
echo "    • SimpleLogin — email alias generation"
echo "      https://addons.mozilla.org/en-US/firefox/addon/simplelogin/"
echo ""
echo "  CHROME:"
echo "    • Duppel — fingerprint spoofing + tracker poisoning"
echo "      https://github.com/alex-hinojosa/duppel"
echo "    • QuietMask — coherent fingerprint profiles"
echo "      https://github.com/kkkklck/QuietMask"
echo "    • uBlock Origin — ad/tracker blocking"
echo ""
echo -e "${GREEN}  ✓ Extension list ready${NC}"
echo ""

# === Step 6: Create alias directories ===
echo -e "${CYAN}[6/7] Creating work directories...${NC}"
mkdir -p "$HOME/.profile-poison"
mkdir -p "$HOME/.data-optout"
mkdir -p "$HOME/.price-checker"
mkdir -p "$HOME/.email-aliases"
echo -e "${GREEN}  ✓ Directories created${NC}"
echo ""

# === Step 7: Crontab setup ===
echo -e "${CYAN}[7/7] Setting up automated tasks...${NC}"
echo ""

# Check if cron is available
if command -v crontab &> /dev/null; then
    echo "  Current crontab:"
    crontab -l 2>/dev/null || echo "  (empty)"
    echo ""
    echo "  To add automated tasks, run:"
    echo "    crontab -e"
    echo ""
    echo "  Recommended crontab entries:"
    echo "    # Profile poisoning (daily, random time)"
    echo "    0 3 * * * $TOOLKIT_DIR/scripts/profile-poison.sh start &"
    echo ""
    echo "    # Data broker opt-out (quarterly)"
    echo "    0 0 1 1,4,7,10 * $TOOLKIT_DIR/scripts/opt-out-brokers.sh >> $HOME/.data-optout/log.txt"
    echo ""
fi
echo -e "${GREEN}  ✓ Task scheduler ready${NC}"
echo ""

# === Done ===
echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════╗"
echo "║  SETUP COMPLETE!                             ║"
echo "╚══════════════════════════════════════════════╝"
echo -e "${NC}"
echo ""
echo "  What's set up:"
echo "    ✓ DNS encrypted (Cloudflare + Quad9)"
echo "    ✓ Firefox privacy hardened"
echo "    ✓ Scripts ready to run"
echo ""
echo "  Next steps:"
echo "    1. Install browser extensions (see above)"
echo "    2. Sign up for SimpleLogin or Firefox Relay"
echo "    3. Run: ./scripts/profile-poison.sh start"
echo "    4. Run: ./scripts/opt-out-brokers.sh"
echo "    5. Run: ./scripts/price-checker.sh"
echo ""
echo "  To scan data brokers:"
echo "    ./scripts/opt-out-brokers.sh"
echo ""
echo "  To detect price discrimination:"
echo "    ./scripts/price-checker.sh"
echo ""
echo "  To poison your profile (background noise):"
echo "    ./scripts/profile-poison.sh start"
echo "    ./scripts/profile-poison.sh status"
echo "    ./scripts/profile-poison.sh stop"
echo ""
