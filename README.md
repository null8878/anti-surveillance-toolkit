# Anti-Surveillance Pricing Toolkit

> **Fighting back against dynamic pricing, data brokers, and corporate surveillance — legally.**
> 
> *"Americans deserve to know how their private data is being used to set the prices they pay."* — FTC Chair Lina Khan, 2025

---

## The Problem

Companies use **your own data against you** to charge you more:

| What They Track | How It Hurts You |
|---|---|
| Browsing history | "This person really wants this flight" → price goes up |
| Device type | iPhone/MacBook = "can afford more" → higher prices |
| Location (GPS/IP) | Rich neighborhood = higher prices shown |
| Cookies & loyalty | "Returning customer" = less incentive to discount |
| Mouse movements | Hovering too long = "desperate buyer" → price increase |
| Search frequency | Same search 5 times = "needs it bad" → $40 more |
| Time of day | Late night shopping = impulsive buyer → higher prices |

**The FTC found** that intermediary firms serve 250+ clients (grocery stores, apparel, airlines) and use your browsing history, precise location, device type, and even mouse movements to set **individualized prices for the same product.**

This is called **Surveillance Pricing** — and it's different from dynamic pricing. Dynamic pricing changes based on supply/demand. Surveillance pricing changes based on **who you appear to be.**

---

## What This Toolkit Does

| Module | What It Does | Legal? |
|---|---|---|
| **Profile Poisoning** | Generates fake browsing noise so trackers get garbage data | Yes — you're just browsing the web |
| **Data Broker Opt-Out** | Submits CCPA/GDPR opt-out requests to 40+ brokers | Yes — they're legally required to comply |
| **Browser Hardening** | Configures anti-fingerprinting extensions | Yes — using privacy tools is your right |
| **Price Detector** | Compares prices across fingerprints to find discrimination | Yes — you're comparing prices |
| **Email Privacy** | Sets up unlimited email aliases per service | Yes — using email aliases is legal |
| **DNS Privacy** | Blocks tracking domains at the network level | Yes — configuring your own DNS is legal |
| **VPN Guide** | Prevents IP-based price discrimination | Yes — using a VPN is legal |

---

## Quick Start

```bash
# Clone the toolkit
git clone https://github.com/null8878/anti-surveillance-toolkit.git
cd anti-surveillance-toolkit

# Run the full setup
chmod +x scripts/*.sh
./scripts/setup.sh
```

---

## The Legal Framework

### Your Rights (Use Them)

**CCPA (California, 20+ states):**
- Right to opt out of data sales (Section 1798.120)
- Right to deletion (Section 1798.105) — 45-day response required
- "Do Not Sell My Personal Information" buttons are legally required

**GDPR (EU/EEA):**
- Right to erasure (Article 17) — 30-day response required
- Data portability (Article 20)
- Right to object to profiling (Article 21)

**FTC Act:**
- Prohibits unfair/deceptive practices
- FTC is actively investigating surveillance pricing (2025-2026)

**State Laws (2025-2026):**
- **Maryland**: First state to ban surveillance pricing in grocery/delivery (Oct 2026)
- **New York**: Algorithmic Pricing Disclosure Act — companies must tell you when algorithms set your price
- **California**: SB 2564 — ban on surveillance pricing (EFF-supported)
- **Colorado, Connecticut**: Consumer data protection laws

### What's Legal For You

All of these are **completely legal:**
- Using a VPN
- Using browser fingerprint protection
- Clearing cookies before shopping
- Using email aliases
- Comparing prices across devices/browsers
- Submitting data broker opt-out requests
- Using incognito/private browsing
- Having someone else check prices for you

### What's Not Legal (For Companies)

- Charging different prices based on race, gender, or protected characteristics
- Ignoring CCPA opt-out requests (45-day window)
- Selling data after you've opted out
- Using your health data for pricing without consent
- Hidden fees that aren't disclosed upfront

---

## Module Details

### 1. Profile Poisoning

See [scripts/profile-poison.sh](scripts/profile-poison.sh)

Generates realistic noise in your data profile:
- Random search queries across diverse topics
- Fake cookie data that mimics real browsing
- Rotated user agents
- Randomized browsing intervals

**Why it works:** Companies build profiles from your browsing patterns. If 30% of your "browsing" is noise, their profile of you becomes unreliable. They can't target pricing on garbage data.

### 2. Data Broker Opt-Out

See [scripts/opt-out-brokers.sh](scripts/opt-out-brokers.sh)

Covers:
- **People Search**: Spokeo, WhitePages, BeenVerified, Intelius, TruePeopleSearch, FastPeopleSearch, Radaris, Nuwber, ThatsThem
- **Marketing Data**: Oracle Data Cloud, Acxiom, Epsilon, LiveRamp
- **Credit/Financial**: Experian, TransUnion, Equifax (prescreen opt-out)
- **Tech Companies**: Google Activity, Facebook Off-Facebook, Amazon Ad Preferences

**Automated alternatives (install separately):**
- [f*ck data brokers](https://databrokers.dev/) — local open-source request generator and progress tracker; no account required
- [Vanish](https://github.com/RAMBOXIE/vanish) — scans 210 brokers, guided opt-out, 30-day verify loop
- [auto-identity-remove](https://github.com/stephenlthorn/auto-identity-remove) — 500+ brokers, CAPTCHA solving, monthly schedule
- [PrivacyWorm](https://github.com/simonlpaige/privacyworm) — local-first, YAML playbooks, review before submit

### 3. Browser Hardening

See [configs/firefox-privacy.js](configs/firefox-privacy.js) and [configs/chrome-flags.txt](configs/chrome-flags.txt)

**Recommended extensions:**

| Extension | Engine | What It Does |
|---|---|---|
| [Fingerprint Defender](https://addons.mozilla.org/en-US/firefox/addon/fingerprint-defender/) | Firefox | Canvas/audio noise, per-domain isolation |
| [Chameleon](https://github.com/00x127/Chameleon) | Firefox | Per-origin stable fingerprints, doesn't break sites |
| [QuietMask](https://github.com/kkkklck/QuietMask) | Chromium | Coherent profiles, per-site isolation, zero telemetry |
| [Duppel](https://github.com/alex-hinojosa/duppel) | Chrome MV3 | Canvas/audio/WebGL spoofing + tracker data poisoning |
| [Bullshield](https://github.com/seam3/bullshield-browser) | Chromium | Full identity alignment across all surfaces |

**Key insight:** Randomizing your fingerprint on every request makes you MORE unique. The best tools give you a **stable but common** fingerprint per site — blending in with thousands of real users.

### 4. Price Discrimination Detector

See [scripts/price-checker.sh](scripts/price-checker.sh)

Compares prices across different browser fingerprints to detect:
- Device-based pricing (iPhone vs Android)
- Location-based pricing (NYC vs rural)
- Cookie-based pricing (new vs returning visitor)
- Referral-based pricing (direct vs aggregator)

### 5. Email Privacy

See [docs/email-privacy.md](docs/email-privacy.md)

**Services:**
- [SimpleLogin](https://simplelogin.io/) — unlimited aliases (free tier, paid with Proton)
- [Firefox Relay](https://relay.firefox.com/) — 5 free aliases
- [AnonAddy](https://addy.io/) — open source, unlimited aliases

**Strategy:** Every service gets a unique email. If one gets breached/spammed, you know who sold it and can disable that one alias.

### 6. Network Privacy

See [scripts/dns-setup.sh](scripts/dns-setup.sh)

Blocks tracking at the DNS level before connections are made.

Blocks tracking at the DNS level before connections are made.

---

## Shopping Counter-Tactics

### Before You Shop
1. Clear all cookies and site data
2. Open incognito/private window
3. Turn off location services
4. Use a VPN (change your apparent location)
5. Use a different email alias

### While Shopping
6. **Don't log in** until checkout (account-based pricing activates on login)
7. **Don't click retargeted ads** (signals high purchase intent → higher price)
8. **Don't hover too long** (mouse tracking detects interest)
9. Compare prices across devices (phone vs laptop vs tablet)

### After Shopping
10. Have a friend check the same item from their device
11. Use price history tools:
    - [CamelCamelCamel](https://camelcamelcamel.com/) — Amazon price history
    - [Camelmart](https://camelmart.com/) — Walmart price history
    - [Keepa](https://keepa.com/) — Amazon price tracker
    - [Google Shopping Price Insights](https://shopping.google.com/) — built-in

---

## Resources

### Tools
- [Vanish](https://github.com/RAMBOXIE/vanish) — 210-broker scanner + guided opt-out
- [auto-identity-remove](https://github.com/stephenlthorn/auto-identity-remove) — 500+ brokers, automated
- [JACOBI](https://github.com/Hussain800/Jacobi_v2) — 24-agent pricing probe
- [PrivacyGuides](https://www.privacyguides.org/) — comprehensive privacy recommendations

### Legal/Education
- [FTC Surveillance Pricing Study](https://www.ftc.gov/system/files/ftc_gov/pdf/sp6b-issue-spotlight.pdf)
- [EFF: Fight Surveillance Pricing](https://www.eff.org/deeplinks/2024/08/fight-surveillance-pricing-we-need-privacy-first)
- [EFF: California Ban](https://www.eff.org/deeplinks/2026/06/californias-bill-ban-surveillance-pricing)
- [KQED: How It Works](https://www.kqed.org/news/12088157/surveillance-pricing-is-making-life-more-expensive-heres-how-it-works-and-what-you-can-do)

### Community
- [Big-Ass Data Broker Opt-Out List](https://github.com/yaelwrites/Big-Ass-Data-Broker-Opt-Out-List)
- [California Data Broker Registry](https://cppa.ca.gov/data_brokers/)
- [Vermont Data Broker Registry](https://www.vermontjudiciary.org/data-broker)

---

## Contributing

This toolkit is MIT licensed. PRs welcome. If you find a new tracking technique or data broker, open an issue.

## Disclaimer

This toolkit uses **legal methods only.** You have the right to privacy, to opt out of data sales, and to compare prices. Companies do not have the right to use your data against you without consent.
