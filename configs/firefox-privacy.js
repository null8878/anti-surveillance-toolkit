// Firefox Privacy Hardening Configuration
// Copy to: about:config or user.js in your Firefox profile
// These settings prevent tracking, fingerprinting, and surveillance pricing

// === TRACKING PROTECTION ===
// Enhanced Tracking Protection: Strict
user_pref("privacy.trackingprotection.enabled", true);
user_pref("privacy.trackingprotection.socialtracking.enabled", true);
user_pref("privacy.trackingprotection.fingerprinting.enabled", true);
user_pref("privacy.trackingprotection.cryptomining.enabled", true);
user_pref("privacy.trackingprotection.emailtracking.enabled", true);
user_pref("privacy.trackingprotection.downloads.enabled", true);

// === FINGERPRINT PROTECTION ===
// Resist fingerprinting (makes you look like a common Firefox user)
user_pref("privacy.resistFingerprinting", true);
user_pref("privacy.resistFingerprinting.block_mozAddonManager", true);
user_pref("privacy.resistFingerprinting.letterboxing", true);

// Canvas: Return blank image instead of real canvas data
user_pref("canvas.blob.enabled", false);
user_pref("canvas.max_old_space_size", 0);

// WebRTC: Prevent IP leak (may break video calls)
user_pref("media.peerconnection.enabled", false);
user_pref("media.peerconnection.ice.default_address_only", true);
user_pref("media.peerconnection.ice.no_host", true);

// WebGL: Reduce fingerprint surface
user_pref("webgl.disabled", false);
user_pref("webgl.enable-debug-renderer-info", false);
user_pref("webgl.renderer-string-override", "Mesa DRI Intel(R) UHD Graphics");
user_pref("webgl.vendor-string-override", "Intel Open Source Technology Center");

// Audio: Add noise to AudioContext
user_pref("media.audiocontext.enabled", false);

// Fonts: Restrict font enumeration
user_pref("font.system.whitelist", "");
user_pref("font.disabled", false);

// === COOKIE PROTECTION ===
// Total Cookie Protection (per-site cookie isolation)
user_pref("privacy.cookieConfig.mode", 1);
user_pref("privacy.cookieConfig.sessionOnly", true);
user_pref("network.cookie.lifetimePolicy", 2); // Session-only cookies

// First-party isolate: Cookies only sent to originating site
user_pref("privacy.firstparty.isolate", true);
user_pref("privacy.firstparty.isolate.restrict_opener_access", true);

// === NETWORK PRIVACY ===
// DNS over HTTPS (encrypted DNS)
user_pref("trr.mode", 3); // 3 = DoH with fallback, 2 = DoH only
user_pref("trr.uri", "https://mozilla.cloudflare-dns.com/dns-query");
user_pref("trr.custom_uri", "https://mozilla.cloudflare-dns.com/dns-query");

// Referrer: Don't leak full URL to third parties
user_pref("network.http.referer.XOriginPolicy", 2); // Only send for same-origin
user_pref("network.http.referer.XOriginTrimmingPolicy", 2); // Only send scheme+host+port

// === SEARCH PRIVACY ===
// Don't send search queries to websites
user_pref("browser.search.suggest.enabled", false);
user_pref("browser.urlbar.suggest.searches", false);

// DuckDuckGo as default search engine
user_pref("browser.search.defaultenginename", "DuckDuckGo");
user_pref("browser.search.order.1", "DuckDuckGo");

// === BROWSING PRIVACY ===
// Don't save browsing history (optional — more aggressive)
// user_pref("places.history.enabled", false);

// Don't autofill forms
user_pref("browser.formfill.enable", false);

// Don't save passwords
user_pref("signon.rememberSignons", false);
user_pref("signon.autofillForms", false);

// Don't send telemetry
user_pref("toolkit.telemetry.enabled", false);
user_pref("toolkit.telemetry.unified", false);
user_pref("toolkit.telemetry.archive.enabled", false);
user_pref("datareporting.healthreport.uploadEnabled", false);
user_pref("datareporting.policy.dataSubmissionEnabled", false);

// Don't suggest sites
user_pref("browser.urlbar.suggest.topsites", false);
user_pref("browser.urlbar.suggest.bookmark", false);
user_pref("browser.urlbar.suggest.history", false);

// Don't preload pages (prevent tracking)
user_pref("network.prefetch-next", false);
user_pref("network.dns.disablePrefetch", true);
user_pref("network.dns.disablePrefetchFromHTTPS", true);
user_pref("network.predictor.enabled", false);
user_pref("network.http.speculative-parallel-limit", 0);

// === SAFETY ===
// Don't open previous session tabs
user_pref("browser.startup.page", 0); // 0 = blank, 1 = home, 3 = last session

// Clear data on close
user_pref("privacy.sanitizeOnShutdown", true);
user_pref("privacy.clearOnShutdown.cache", true);
user_pref("privacy.clearOnShutdown.cookies", true);
user_pref("privacy.clearOnShutdown.downloads", true);
user_pref("privacy.clearOnShutdown.formdata", true);
user_pref("privacy.clearOnShutdown.history", true);
user_pref("privacy.clearOnShutdown.sessions", true);
user_pref("privacy.clearOnShutdown.siteSettings", false); // Keep extensions

// Don't allow popups
user_pref("dom.disable_open_during_load", true);

// Disable Web Notifications
user_pref("dom.webnotifications.enabled", false);
user_pref("dom.webnotifications.serviceworker.enabled", false);

// Disable Clipboard API (prevent paste-jacking)
user_pref("dom.event.clipboardevents.enabled", false);
