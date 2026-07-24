# Email Privacy Guide

## Why Email Aliases Matter

Every service you sign up for gets your email. That email becomes a **tracking identifier** across:
- Data broker databases
- Advertising networks (cross-site tracking via email hash matching)
- Breach databases (sold on dark web)
- Marketing lists (sold between companies)

**One email = one identity they can track everywhere.**

**Unlimited aliases = every service sees a different "person."**

---

## Recommended Services

### Tier 1: Best Overall

#### [SimpleLogin](https://simplelogin.io/) (Proton-owned)
- **Free tier:** 10 aliases, 1 domain
- **Paid ($30/yr):** Unlimited aliases, custom domains, PGP encryption
- **Why:** Owned by Proton, open source, no logging, works with any email provider
- **Setup:**
  1. Create account at simplelogin.io
  2. Install browser extension (Chrome/Firefox)
  3. On any signup form, click the SimpleLogin icon → generates unique alias
  4. Emails forward to your real inbox
  5. You can disable any alias instantly

#### [Firefox Relay](https://relay.firefox.com/)
- **Free tier:** 5 aliases, email forwarding
- **Paid ($12/yr):** Unlimited aliases + email masking
- **Why:** Mozilla-backed, integrates with Firefox, no tracking
- **Setup:**
  1. Sign in with Firefox account
  2. Install Firefox Relay extension
  3. Click relay icon on any email field → generates alias

### Tier 2: Self-Hosted

#### [AnonAddy](https://addy.io/)
- **Free tier:** Unlimited shared-domain aliases
- **Paid ($12/yr):** Custom domains, PGP, API
- **Why:** Open source, self-hostable, no external dependencies
- **Setup:**
  1. Create account at addy.io
  2. Install browser extension
  3. Generate aliases on demand

### Tier 3: Email Provider with Built-in Aliasing

#### [Proton Mail](https://proton.me/mail)
- **Free tier:** 10 aliases
- **Paid ($48/yr):** Unlimited aliases + SimpleLogin included
- **Why:** End-to-end encrypted, Swiss privacy laws, built-in aliasing

#### [Tutanota](https://tutanota.com/)
- **Free tier:** 1 alias
- **Paid ($12/yr):** 5 aliases, custom domains
- **Why:** Encrypted, German privacy laws

---

## The Alias Strategy

### For Every Service Category, Use a Different Alias Pattern

| Service Type | Alias Pattern | Example | Why |
|---|---|---|---|
| Banking/Finance | `[name]-fin-[service]@alias.com` | john-fin-chase@alias.com | Know if bank data leaks |
| Shopping | `[name]-shop-[service]@alias.com` | john-shop-amazon@alias.com | Track marketing list sales |
| Social Media | `[name]-social-[service]@alias.com` | john-social-facebook@alias.com | Isolate social graph data |
| Work/Professional | `[name]-work-[service]@alias.com` | john-work-linkedin@alias.com | Keep work identity separate |
| Throwaway/One-time | `[name]-temp-[service]@alias.com` | john-temp-newsletter@alias.com | Disposable, disable after use |
| Government/Medical | `[name]-gov-[service]@alias.com` | john-gov-irs@alias.com | High-security, never disable |

### When to Disable an Alias

Disable an alias immediately if:
- You start receiving spam on it (service sold your data)
- You get breach notification emails
- You no longer use the service
- You see the email in a data broker search

---

## Setup Checklist

- [ ] Choose an alias service (SimpleLogin recommended)
- [ ] Install the browser extension
- [ ] Create aliases for your top 10 most-used services
- [ ] Set up aliases for banking and financial services
- [ ] Create a "burn" alias for one-time signups
- [ ] Test that forwarding works (send test email to alias)
- [ ] Set up a calendar reminder to review aliases quarterly

---

## Advanced: Custom Domain Aliases

If you own a domain (like edwardclark.shop), you can use it with alias services:

1. Add your domain to SimpleLogin/AnonAddy
2. Add the required DNS records (SPF, DKIM, MX)
3. Now you can create unlimited aliases at your domain:
   - `random-string@edwardclark.shop`
   - Every service gets a unique address at YOUR domain
   - If one leaks, you know exactly who sold it
   - You can disable it without affecting other services

---

## What NOT to Do

1. **Don't use one email for everything** — this is what they want
2. **Don't use your real email for marketing/newsletters** — use aliases
3. **Don't give your real email to data brokers** — opt out first
4. **Don't forget to check your alias inbox** — important emails come here
5. **Don't use disposable email services** (Guerrilla Mail, etc.) for anything important — they're public and temporary

---

## Privacy Impact

With unlimited email aliases:
- **Data brokers** can't link your accounts across services
- **Marketing networks** can't build a cross-site profile
- **Breach impact** is contained to one service
- **Spam** can be traced to the seller and eliminated
- **Surveillance pricing** can't use your email history against you
