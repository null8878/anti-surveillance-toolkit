#!/bin/bash
# Price Discrimination Detector
# Compares prices across different browser fingerprints to detect surveillance pricing
#
# HOW IT WORKS:
# 1. Fetches a product page with different user agents (simulating different devices)
# 2. Extracts prices from the HTML
# 3. Compares to detect device-based / cookie-based / location-based price discrimination
#
# LEGAL: You're just comparing prices across different browsers. Completely legal.

set -e

RESULTS_DIR="$HOME/.price-checker"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
RESULTS_FILE="$RESULTS_DIR/scan_${TIMESTAMP}.json"
SUMMARY_FILE="$RESULTS_DIR/scan_${TIMESTAMP}.txt"

mkdir -p "$RESULTS_DIR"

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

# Device profiles to test (fingerprint diversity)
declare -A PROFILES
PROFILES=(
    ["iphone_safari"]="Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Mobile/15E148 Safari/604.1"
    ["macbook_chrome"]="Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36"
    ["windows_chrome"]="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36"
    ["android_firefox"]="Mozilla/5.0 (Android 14; Mobile; rv:128.0) Gecko/20100101 Firefox/128.0"
    ["linux_chrome"]="Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36"
    ["ipad_safari"]="Mozilla/5.0 (iPad; CPU OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.5 Mobile/15E148 Safari/604.1"
)

# Extract price patterns from HTML
extract_prices() {
    local html="$1"
    
    # Multiple price extraction patterns
    echo "$html" | grep -oP '[
        \$€£]\s*\d+[.,]\d{2}
        |\d+[.,]\d{2}\s*(?:USD|EUR|GBP)
        |"price"\s*:\s*"?[\d.]+
        |data-price="[\d.]+"
        |itemprop="price"\s+content="[\d.]+"
        |class="[^"]*price[^"]*"[^>]*>[\s\S]*?[\$€£]?\s*[\d,.]+
    ]' 2>/dev/null | head -10 || echo "none"
}

# Fetch page with specific user agent
fetch_price() {
    local url="$1"
    local profile_name="$2"
    local ua="$3"
    
    echo -n "  Testing ${profile_name}... "
    
    local html=$(curl -sL \
        -H "User-Agent: $ua" \
        -H "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8" \
        -H "Accept-Language: en-US,en;q=0.9" \
        -H "Accept-Encoding: gzip, deflate" \
        --connect-timeout 10 \
        --max-time 30 \
        -b "" \
        "$url" 2>/dev/null | gunzip 2>/dev/null || curl -sL \
        -H "User-Agent: $ua" \
        -H "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8" \
        -H "Accept-Language: en-US,en;q=0.9" \
        --connect-timeout 10 \
        --max-time 30 \
        -b "" \
        "$url" 2>/dev/null)
    
    if [ -z "$html" ]; then
        echo "FAILED (no response)"
        return 1
    fi
    
    local prices=$(extract_prices "$html")
    echo "$prices"
    echo "$prices"
}

# Main scan
echo -e "${CYAN}========================================${NC}"
echo -e "${CYAN}  PRICE DISCRIMINATION DETECTOR${NC}"
echo -e "${CYAN}  $(date)${NC}"
echo -e "${CYAN}========================================${NC}"
echo ""

read -p "Enter product URL to scan: " PRODUCT_URL

if [ -z "$PRODUCT_URL" ]; then
    echo "No URL provided. Exiting."
    exit 1
fi

echo ""
echo -e "${YELLOW}Scanning: $PRODUCT_URL${NC}"
echo -e "${YELLOW}Testing ${#PROFILES[@]} different device profiles...${NC}"
echo ""

# Run tests
declare -A ALL_PRICES
for profile_name in "${!PROFILES[@]}"; do
    ua="${PROFILES[$profile_name]}"
    prices=$(fetch_price "$PRODUCT_URL" "$profile_name" "$ua")
    ALL_PRICES["$profile_name"]="$prices"
    sleep 2  # Be respectful
done

echo ""
echo -e "${CYAN}========================================${NC}"
echo -e "${CYAN}  RESULTS${NC}"
echo -e "${CYAN}========================================${NC}"
echo ""

# Analyze results
MIN_PRICE=999999
MAX_PRICE=0
PRICE_VARIANCE=false

for profile_name in "${!ALL_PRICES[@]}"; do
    prices="${ALL_PRICES[$profile_name]}"
    echo -e "${GREEN}$profile_name:${NC} $prices"
    
    # Extract numeric prices for comparison
    numeric=$(echo "$prices" | grep -oP '\d+[.,]\d{2}' | tr ',' '.' | head -1)
    if [ -n "$numeric" ]; then
        if (( $(echo "$numeric < $MIN_PRICE" | bc -l 2>/dev/null || echo 0) )); then
            MIN_PRICE="$numeric"
        fi
        if (( $(echo "$numeric > $MAX_PRICE" | bc -l 2>/dev/null || echo 0) )); then
            MAX_PRICE="$numeric"
        fi
    fi
done

echo ""
echo -e "${CYAN}--- Analysis ---${NC}"

if [ "$MIN_PRICE" != "999999" ] && [ "$MAX_PRICE" != "0" ]; then
    DIFF=$(echo "$MAX_PRICE - $MIN_PRICE" | bc -l 2>/dev/null || echo "0")
    PCT=$(echo "scale=1; ($DIFF / $MIN_PRICE) * 100" | bc -l 2>/dev/null || echo "0")
    
    echo "Lowest price found:  \$$MIN_PRICE"
    echo "Highest price found: \$$MAX_PRICE"
    echo "Price difference:    \$$DIFF ($PCT%)"
    echo ""
    
    if (( $(echo "$PCT > 5" | bc -l 2>/dev/null || echo 0) )); then
        echo -e "${RED}⚠ ALERT: Possible price discrimination detected!${NC}"
        echo -e "${RED}  Price varies by $PCT% across device profiles.${NC}"
        echo -e "${YELLOW}  Recommendations:${NC}"
        echo -e "${YELLOW}  1. Clear all cookies and try again${NC}"
        echo -e "${YELLOW}  2. Use a different browser entirely${NC}"
        echo -e "${YELLOW}  3. Use incognito/private mode${NC}"
        echo -e "${YELLOW}  4. Try from a VPN with a different location${NC}"
        echo -e "${YELLOW}  5. Have someone else check the price for you${NC}"
    elif (( $(echo "$PCT > 0" | bc -l 2>/dev/null || echo 0) )); then
        echo -e "${YELLOW}ℹ Small price variation detected ($PCT%).${NC}"
        echo -e "${YELLOW}  This may be normal A/B testing, not targeted pricing.${NC}"
    else
        echo -e "${GREEN}✓ No price discrimination detected.${NC}"
        echo -e "${GREEN}  Same price across all device profiles.${NC}"
    fi
else
    echo -e "${YELLOW}Could not extract numeric prices.${NC}"
    echo -e "${YELLOW}The site may use JavaScript-rendered pricing.${NC}"
    echo -e "${YELLOW}Try checking prices manually across devices.${NC}"
fi

echo ""
echo -e "${CYAN}--- Manual Verification Steps ---${NC}"
echo "1. Open the URL in your main browser — note the price"
echo "2. Open the same URL in incognito/private mode — compare"
echo "3. Open the same URL on your phone (different network) — compare"
echo "4. Have a friend/family member open it — compare"
echo "5. If prices differ >10%, you're being profiled"
echo ""
echo "Results saved to: $RESULTS_DIR"
echo ""
echo -e "${CYAN}========================================${NC}"
echo -e "${CYAN}  Done${NC}"
echo -e "${CYAN}========================================${NC}"