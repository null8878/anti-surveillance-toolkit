# VPN Guide for Anti-Surveillance Pricing

## Why a VPN Matters

Your IP address reveals:
- Your approximate location (city-level)
- Your ISP (and your identity to the ISP)
- Whether you're on a residential or mobile network
- Your network quality (fiber, cable, mobile)

**Companies use this for pricing:**
- Rich neighborhoods get higher prices
- Mobile users get different prices than desktop
- Different cities see different prices
- "Premium" IP ranges get premium prices

## Recommended VPNs

### Tier 1: Best for Privacy

| VPN | Price | Privacy | Speed | Notes |
|---|---|---|---|---|
| **Mullvad** | €5/mo | ★★★★★ | Fast | No email needed, cash accepted, Swedish law |
| **ProtonVPN** | $5/mo | ★★★★★ | Fast | Swiss law, open source, free tier available |
| **IVPN** | $6/mo | ★★★★★ | Fast | No email needed, audited |

### Tier 2: Good Options

| VPN | Price | Privacy | Speed | Notes |
|---|---|---|---|---|
| **Windscribe** | $5/mo | ★★★★☆ | Good | Free tier (10GB/mo), built-in ad blocker |
| **NordVPN** | $3/mo | ★★★☆☆ | Fast | Large network, but aggressive marketing |
| **ExpressVPN** | $8/mo | ★★★☆☆ | Fast | Expensive, owned by Kape Technologies |

### Avoid

| VPN | Why |
|---|---|
| Free VPNs (most) | Sell your data, show ads, inject trackers |
| Hola VPN | Uses your bandwidth as exit node |
| Betternet | Logs everything, contains trackers |
| Any VPN owned by data companies | Check ownership chain |

## VPN Strategy for Shopping

### Before Shopping
1. Connect to VPN in a DIFFERENT city/state
2. Use a different exit node than your usual one
3. Clear all cookies before browsing
4. Use incognito/private window

### While Shopping
5. Don't log into any accounts (account-based pricing)
6. Don't use saved payment methods
7. Compare prices with VPN on vs off

### For Maximum Effect
8. Have someone in a different city check the same product
9. Try different VPN server locations (NYC vs rural)
10. Compare mobile vs desktop on different networks

## VPN Setup on Linux

```bash
# Mullvad (recommended)
# Install
wget https://mullvad.net/download/app/deb/latest -O mullvad.deb
sudo dpkg -i mullvad.deb

# Connect
mullvad connect

# Set to auto-connect
mullvad auto-connect on

# Set to kill switch (block traffic if VPN drops)
mullvad kill-switch on

# Check status
mullvad status
```

## Important Notes

- VPNs don't make you anonymous — they shift trust from ISP to VPN provider
- Choose a VPN that accepts cash (Mullvad) if you want maximum privacy
- Always use kill switch to prevent DNS leaks
- VPN + browser fingerprint protection + email aliases = strong privacy

---
