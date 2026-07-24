#!/bin/bash
# Profile Poisoning Script
# Generates realistic noise in your browsing profile
# Companies that track you get garbage data instead of your real habits
#
# LEGAL: You're just browsing the web. Nothing harmful here.

set -e

NOISE_DIR="$HOME/.profile-poison"
LOG_FILE="$NOISE_DIR/poison.log"
PID_FILE="$NOISE_DIR/poison.pid"

mkdir -p "$NOISE_DIR"

# Diverse interest categories to generate realistic noise
declare -A CATEGORIES
CATEGORIES=(
    ["luxury"]="louis vuitton prices|hermes birkin cost|rolls royce configurator|patek philippe catalog"
    ["demographics_old"]="aarp membership benefits|medicare supplement plans|retirement community florida"
    ["demographics_young"]="tiktok viral trends|nike drop 2026|best gaming mouse under 50"
    ["automotive"]="ford f150 price 2026|tesla model y lease|toyota camry dealer near me"
    ["real_estate"]="homes for sale austin tx|mortgage rates today|apartment rent san francisco"
    ["health"]="keto diet meal plan|best protein powder|how to lower cholesterol naturally"
    ["tech"]="best vpn 2026|linux desktop setup|mechanical keyboard recommendation"
    ["finance"]="high yield savings account|crypto tax rules|how to invest in index funds"
    ["travel"]="cheap flights to europe|all inclusive resort mexico|backpack southeast asia"
    ["parenting"]="best baby stroller|childproofing tips|kids birthday party ideas"
    ["diy"]="woodworking projects beginners|home depot coupons|best cordless drill 2026"
    ["random"]="how to train a cat|history of cheese|what is quantum computing"
)

# Generate a random search query from categories
generate_noise_query() {
    local cats=("${!CATEGORIES[@]}")
    local random_cat="${cats[RANDOM % ${#cats[@]}]}"
    local queries="${CATEGORIES[$random_cat]}"
    local IFS='|'
    local query_array=($queries)
    echo "${query_array[RANDOM % ${#query_array[@]}]}"
}

# Add randomized delays to mimic human behavior
human_delay() {
    local min=${1:-5}
    local max=${2:-30}
    local delay=$((RANDOM % (max - min + 1) + min))
    sleep "$delay"
}

# Poison via Tor/privacy search (generates real search traffic)
poison_search() {
    local query=$(generate_noise_query)
    local encoded_query=$(python3 -c "import urllib.parse; print(urllib.parse.quote('$query'))")
    
    # Use DuckDuckGo (doesn't track) — generates noise in network traffic patterns
    curl -s -o /dev/null \
        -H "User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36" \
        "https://lite.duckduckgo.com/lite/?q=$encoded_query" 2>/dev/null
    
    echo "[$(date)] Poisoned: $query" >> "$LOG_FILE"
}

# Generate fake browsing cookies/profile data
generate_noise_cookies() {
    local cookie_file="$NOISE_DIR/noise_cookies_$(date +%s).txt"
    
    # Generate realistic-looking but fake cookie data
    python3 -c "
import json, random, string, time

cookies = []
for _ in range(random.randint(5, 15)):
    domain = random.choice([
        '.amazon.com', '.google.com', '.facebook.com', '.target.com',
        '.walmart.com', '.bestbuy.com', '.booking.com', '.expedia.com',
        '.zillow.com', '.trulia.com', '.cars.com', '.autotrader.com'
    ])
    cookies.append({
        'name': ''.join(random.choices(string.ascii_lowercase, k=random.randint(8,16))),
        'value': ''.join(random.choices(string.ascii_letters + string.digits, k=random.randint(20,40))),
        'domain': domain,
        'path': '/',
        'expires': int(time.time()) + random.randint(86400, 31536000),
    })

with open('$cookie_file', 'w') as f:
    json.dump(cookies, f, indent=2)
print(f'Generated {len(cookies)} noise cookies')
" 2>/dev/null
}

# Rotate user agents to create diverse profile
rotate_user_agent() {
    local agents=(
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36"
        "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36"
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:128.0) Gecko/20100101 Firefox/128.0"
        "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Safari/537.36"
        "Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15"
        "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Mobile Safari/537.36"
    )
    echo "${agents[RANDOM % ${#agents[@]}]}"
}

# Main poison loop
run_poison() {
    echo "=== Profile Poison Activated ==="
    echo "PID: $$"
    echo "$$" > "$PID_FILE"
    echo "Logging to: $LOG_FILE"
    echo ""
    
    while true; do
        # Random interval between actions (2-10 minutes)
        human_delay 120 600
        
        local action=$((RANDOM % 3))
        case $action in
            0) poison_search ;;
            1) generate_noise_cookies ;;
            2) 
                local ua=$(rotate_user_agent)
                local site=$(shuf -n 1 -e \
                    "https://www.amazon.com/dp/B0EXAMPLE" \
                    "https://www.bestbuy.com/site/searchpage.jsp" \
                    "https://www.target.com/s?searchTerm" \
                    "https://www.zillow.com/homes" \
                    "https://www.booking.com/searchresults")
                curl -s -o /dev/null -H "User-Agent: $ua" "$site" 2>/dev/null
                echo "[$(date)] Visited: $site (UA: ${ua:0:30}...)" >> "$LOG_FILE"
                ;;
        esac
    done
}

# Stop poison
stop_poison() {
    if [ -f "$PID_FILE" ]; then
        local pid=$(cat "$PID_FILE")
        if kill -0 "$pid" 2>/dev/null; then
            kill "$pid"
            rm -f "$PID_FILE"
            echo "Profile poison stopped (PID: $pid)"
        else
            echo "Poison process not running"
            rm -f "$PID_FILE"
        fi
    else
        echo "No poison process found"
    fi
}

status_poison() {
    if [ -f "$PID_FILE" ]; then
        local pid=$(cat "$PID_FILE")
        if kill -0 "$pid" 2>/dev/null; then
            echo "Profile poison: RUNNING (PID: $pid)"
            echo "Log entries: $(wc -l < "$LOG_FILE" 2>/dev/null || echo 0)"
        else
            echo "Profile poison: STOPPED (stale PID file)"
        fi
    else
        echo "Profile poison: NOT STARTED"
    fi
}

case "${1:-start}" in
    start)   run_poison ;;
    stop)    stop_poison ;;
    status)  status_poison ;;
    *)       echo "Usage: $0 {start|stop|status}" ;;
esac
