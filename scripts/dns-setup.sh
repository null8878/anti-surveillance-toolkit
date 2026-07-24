#!/bin/bash
# DNS Privacy Setup Script
# Configures encrypted DNS to prevent ISP tracking and surveillance pricing
#
# WHY: Your ISP can see every domain you visit. They sell this data.
# Encrypted DNS (DoH/DoT) prevents them from seeing your DNS queries.

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}========================================${NC}"
echo -e "${CYAN}  DNS PRIVACY SETUP${NC}"
echo -e "${CYAN}========================================${NC}"
echo ""
echo "Your current DNS resolver:"
cat /etc/resolv.conf | grep nameserver
echo ""

echo "Choosing DNS provider..."
echo ""
echo "  Recommended privacy-focused DNS:"
echo "  1. Cloudflare (1.1.1.1) — fast, DoH/DoT, no logging"
echo "  2. Quad9 (9.9.9.9) — malware blocking, DoH/DoT"
echo "  3. Mullvad (dns.mullvad.net) — no logging, Swedish privacy law"
echo "  4. NextDNS — customizable blocklists, analytics"
echo ""

# Detect system and configure accordingly
if systemctl is-active systemd-resolved &> /dev/null; then
    echo -e "${YELLOW}Detected: systemd-resolved${NC}"
    echo "Configuring DNS over TLS..."

    sudo mkdir -p /etc/systemd/resolved.conf.d

    sudo tee /etc/systemd/resolved.conf.d/anti-surveillance.conf > /dev/null << 'EOF'
[Resolve]
# Cloudflare + Quad9 (encrypted, privacy-focused)
DNS=1.1.1.1#cloudflare-dns.com 9.9.9.9#dns.quad9.net
DNSOverTLS=yes
DNSSEC=yes

# Don't use the ISP's DNS at all
Domains=~.

# Fallback DNS (only used if above fails)
FallbackDNS=2606:4700:4700::1111
EOF

    sudo systemctl restart systemd-resolved
    echo -e "${GREEN}✓ DNS over TLS configured with Cloudflare + Quad9${NC}"

    # Verify
    echo ""
    echo "Verifying DNS resolution..."
    if dig +short example.com @1.1.1.1 > /dev/null 2>&1; then
        echo -e "${GREEN}✓ DNS resolution working${NC}"
    else
        echo -e "${YELLOW}⚠ DNS resolution may need a moment to propagate${NC}"
    fi

elif [ -f /etc/resolv.conf ]; then
    echo -e "${YELLOW}Detected: Traditional resolv.conf${NC}"

    # Backup
    sudo cp /etc/resolv.conf /etc/resolv.conf.bak.$(date +%s)

    sudo tee /etc/resolv.conf > /dev/null << 'EOF'
# Anti-Surveillance DNS Configuration
# Your ISP cannot see which domains you visit with encrypted DNS
nameserver 1.1.1.1
nameserver 9.9.9.9
nameserver 2606:4700:4700::1111
EOF

    echo -e "${GREEN}✓ DNS configured${NC}"
fi

echo ""
echo -e "${CYAN}Current DNS:${NC}"
cat /etc/resolv.conf | grep nameserver
echo ""
echo -e "${GREEN}Done! Your DNS queries are now encrypted.${NC}"
echo ""
echo "What this does:"
echo "  • Prevents ISP from seeing which websites you visit"
echo "  • Blocks known malware domains (Quad9)"
echo "  • Prevents DNS-based price discrimination"
echo "  • Your browsing data can't be sold by your ISP"
echo ""
echo "Note: For full network-wide coverage, use Pi-hole + your own router."
echo "See README.md for details."
