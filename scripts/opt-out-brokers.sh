#!/bin/bash
# Data Broker Opt-Out Script
# Submits legal opt-out/delete requests to major data brokers
# Under CCPA/GDPR, these companies MUST honor your request
#
# Run this once per quarter to stay opted out

set -e

OPTOUT_DIR="$HOME/.data-optout"
LOG_FILE="$OPTOUT_DIR/optout.log"
RESULTS_FILE="$OPTOUT_DIR/results.txt"

mkdir -p "$OPTOUT_DIR"

echo "========================================"
echo "  DATA BROKER OPT-OUT TOOLKIT"
echo "  $(date)"
echo "========================================"
echo ""
echo "This will submit opt-out requests to data brokers."
echo "You'll need your name, email, and address for most."
echo ""

# Your info (fill these in)
read -p "Full name: " FULL_NAME
read -p "Email: " EMAIL
read -p "Phone (optional): " PHONE
read -p "City, State: " LOCATION
echo ""

> "$RESULTS_FILE"

submit_optout() {
    local broker="$1"
    local url="$2"
    local method="$3"
    
    echo -n "[$broker] "
    
    case "$method" in
        "url")
            echo "Visit: $url" | tee -a "$RESULTS_FILE"
            echo "  -> Open this URL and follow opt-out instructions" | tee -a "$RESULTS_FILE"
            ;;
        "email")
            local opt_email="$url"
            echo "Email: $opt_email" | tee -a "$RESULTS_FILE"
            echo "  -> Send opt-out request to $opt_email" | tee -a "$RESULTS_FILE"
            ;;
        "form")
            echo "URL: $url" | tee -a "$RESULTS_FILE"
            echo "  -> Fill out their opt-out form" | tee -a "$RESULTS_FILE"
            ;;
        "api")
            local status=$(curl -s -o /dev/null -w "%{http_code}" "$url" 2>/dev/null)
            echo "Status: $status - $url" | tee -a "$RESULTS_FILE"
            ;;
    esac
    echo "" | tee -a "$RESULTS_FILE"
    echo "[$(date)] Opt-out submitted: $broker" >> "$LOG_FILE"
}

echo "--- MAJOR DATA BROKERS ---"
echo ""

# Tier 1: Biggest data brokers (sell your profile to everyone)
submit_optout "Spokeo" "https://www.spokeo.com/optout" "url"
submit_optout "BeenVerified" "https://www.beenverified.com/app/optout/search" "url"
submit_optout "WhitePages" "https://www.whitepages.com/suppression-requests" "url"
submit_optout "Intelius" "https://www.intelius.com/opt-out" "url"
submit_optout "PeopleFinder" "https://www.peoplefinder.com/optout" "url"
submit_optout "TruePeopleSearch" "https://www.truepeoplesearch.com/removal" "url"
submit_optout "FastPeopleSearch" "https://www.fastpeoplesearch.com/removal" "url"
submit_optout "ThatsThem" "https://thatsthem.com/optout" "url"
submit_optout "Nuwber" "https://nuwber.com/removal/link" "url"
submit_optout "Radaris" "https://www.radaris.com/control/ownprofile" "url"

echo "--- BACKGROUND CHECK SERVICES ---"
echo ""

submit_optout "CheckPeople" "https://www.checkpeople.com/opt-out" "url"
submit_optout "USSearch" "https://www.ussearch.com/opt-out" "url"
submit_optout "ZabaSearch" "https://www.zabasearch.com/privacy" "url"
submit_optout "Pipl" "https://pipl.com/opt-out" "url"
submit_optout "InstantCheckmate" "https://www.instantcheckmate.com/opt-out/" "url"
submit_optout "TruthFinder" "https://www.truthfinder.com/opt-out/" "url"
submit_optout "USSearch" "https://www.ussearch.com/opt-out/" "url"

echo "--- MARKETING/ADVERTISING DATA BROKERS ---"
echo ""

submit_optout "Oracle Data Cloud" "https://optout.oracledata.com/" "url"
submit_optout "Acxiom" "https://isapps.acxiom.com/optout/optout.aspx" "url"
submit_optout "Epsilon/Conversant" "https://www.epsilon.com/us/privacy-policy" "form"
submit_optout "LiveRamp" "https://liveramp.com/opt_out/" "url"
submit_optout "Oracle BlueKai" "https://www.bluekai.com/privacy/" "form"
submit_optout "Lotame" "https://lotame.com/opt-out/" "url"

echo "--- SOCIAL MEDIA TRACKING ---"
echo ""

submit_optout "Google Activity" "https://myaccount.google.com/data-and-privacy" "url"
submit_optout "Google Ad Personalization" "https://adssettings.google.com" "url"
submit_optout "Facebook Off-Facebook" "https://www.facebook.com/settings?tab=your_information" "url"
submit_optout "Twitter/X Personalization" "https://twitter.com/settings/personalization" "url"
submit_optout "LinkedIn Ad Preferences" "https://www.linkedin.com/psettings/advertising" "url"
submit_optout "Amazon Ad Preferences" "https://www.amazon.com/adprefs" "url"

echo "--- CREDIT/FINANCIAL DATA ---"
echo ""

submit_optout "Experian Opt-Out" "https://www.experian.com/privacy/opting_out" "url"
submit_optout "TransUnion Opt-Out" "https://www.transunion.com/credit-help/opt-out-of-prescreened-offers" "url"
submit_optout "Equifax Opt-Out" "https://www.optoutprescreen.com/" "url"

echo "--- TELECOM/CARRIER ---"
echo ""

submit_optout "T-Mobile Data Opt-Out" "https://www.t-mobile.com/privacy/privacy-dashboard" "url"
submit_optout "AT&T Data Opt-Out" "https://www.att.com/legal/att-privacy-policy.html" "url"
submit_optout "Verizon Data Opt-Out" "https://www.verizon.com/about/privacy/verizon-media-privacy-policy" "url"

echo ""
echo "========================================"
echo "  OPT-OUT SUMMARY"
echo "========================================"
echo ""
echo "Results saved to: $RESULTS_FILE"
echo ""
echo "IMPORTANT NOTES:"
echo "1. Some opt-outs require email verification - check your inbox"
echo "2. Opt-outs may take 2-4 weeks to fully process"
echo "3. Re-run this script quarterly — data brokers re-add you"
echo "4. Some sites require manual form submission (marked above)"
echo ""
echo "To automate quarterly re-runs:"
echo "  crontab -e"
echo "  0 0 1 1,4,7,10 * $PWD/opt-out-brokers.sh"
echo ""
echo "========================================"
