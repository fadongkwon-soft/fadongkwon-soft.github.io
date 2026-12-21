---
title: "Four Weeks After an AdMob Ban: Proving External Bot Traffic with Telemetry and Filing a Second Appeal"
description: "How I spent four weeks after a rejected first appeal shipping app-level anti-IVT defenses, collecting finalized Play Console stats, wiring Firebase Analytics custom dimensions, and cross-checking Unity LevelPlay logs before submitting a data-backed second appeal."
date: 2026-12-16 22:45:00 +0900
categories: [Devlog, Engineering]
pin: false
image:
  path: /assets/img/20261216_admob-reappeal-and-telemetry-evidence/cover.jpg
  alt: Editorial illustration representing mobile app ad shields and telemetry log verification
permalink: /posts/admob-reappeal-and-telemetry-evidence/
alt_url: /ko/posts/admob-reappeal-and-telemetry-evidence/
tags: [google-play, admob, adsense, firebase, solo-developer, devlog]
---

> **Update (Dec 21, 2026):** The data-backed second appeal was rejected with the exact same zero-explanation boilerplate template. I am parting ways with Google AdSense and AdMob for good. 👉 [Read the follow-up: A Copy-Paste Rejection Even With Hard Telemetry](/posts/google-adsense-admob-goodbye/)
{: .prompt-warning }

On November 18, 2026, my Google publisher account (AdSense/AdMob) was permanently disabled for invalid traffic. The initial appeal I rushed out 14 hours later was rejected within 15 hours on November 19.

Knowing how rarely Google overturns invalid-traffic bans, I immediately began migrating my monetization pipeline to **Unity LevelPlay** as the primary path forward. At the same time, I wanted to understand why the first appeal failed and build verifiable, client-side telemetry that could separate legitimate Play users from external automated traffic. Over the next four weeks (Nov 19 – Dec 16), I shipped app-level safeguards, gathered finalized Play Console metrics, deployed Firebase Analytics custom dimensions, and prepared a fully data-backed second appeal.

---

## 1. Why the First Appeal Failed in 15 Hours

The anomaly between November 14 and 17 was stark: across roughly 90 apps—including 36 dormant ones with zero prior impressions—daily clicks surged 6–10× and several apps recorded more clicks than impressions. However, my hastily submitted first appeal had three clear gaps:

1. **Fixes were still "planned":** Installer-source checks, daily caps, and banner spacing had not yet been implemented or shipped to Google Play.
2. **Incomplete Play Console stats:** Finalized Play install and active-user figures for November 16–17 had not settled yet.
3. **No client-side telemetry:** Without Firebase Analytics integrated at the time, I had no independent telemetry showing clean behavior among real users.

---

## 2. Four Steps Taken Over Four Weeks

### 1) Rolling Out Anti-IVT Defenses Across 100+ Live Apps (Nov 19–20)
I implemented every planned safeguard inside our shared Android shell and rolled out updates across more than 100 Google Play apps—all reviewed and approved in production:

- **Installer-source verification:** Release builds verify the Google Play installer (`com.android.vending`). Any sideloaded, repackaged, emulated, or rooted execution is blocked from initializing the ad SDK and requests zero live ads.
- **Ad warmup gate:** Ads stay uninitialized until an install accumulates 3 minutes of active foreground usage plus a second launch or one completed round—blocking launch-and-click bots at the door.
- **Accidental-click prevention:** Enforced a 20-ads/day cap on interstitial/rewarded formats, 10dp banner separation gaps, and banner hiding during active gameplay in high-touch games.

### 2) Pulling Finalized Nov 14–17 Play Console Statistics (Nov 24)
Once Play Console metrics finalized, I audited the exact apps hit by the Nov 14–17 click spike:

- One party hub app logged 229 AdMob impressions and 62 clicks over Nov 14–17, yet finalized Play stats showed **1 active user all week** (my own registered dev phone, unused since Nov 7) and 0–1 device acquisitions.
- Other affected titles showed the same flatline in Play installs and active users, confirming the spike came from external non-Play traffic.

### 3) Integrating Firebase Analytics & Custom Dimensions (Nov 24 – Dec 2)
While migrating apps to Unity LevelPlay, I integrated **Firebase Analytics** with privacy-preserving integrity telemetry (no AAID, no PII):

- **User properties:** `install_source` (`play` / `other` / `unknown`), `trust_state` (`trusted` vs. untrusted reason), and `is_hub`.
- **Ad events:** Impressions and clicks tagged with `ad_format` and `ad_network`.

On December 2, I registered all five as **GA4 Custom Dimensions** across the three Firebase projects covering our app catalog so post-fix traffic could be cleanly segmented.

### 4) Cross-Checking 13 Days of GA4 & LevelPlay Telemetry (Dec 3–15)
Evaluating the two-week window from December 3 to 15 revealed two sharp contrasts:

1. **Real Play user banner CTR is remarkably clean at `0.45%`**
   - In GA4 across Dec 3–15, 7,207 of 7,208 ad impressions (99.99%) and 345 of 345 clicks (100%) came exclusively from `install_source = play` and `trust_state = trusted`.
   - Global GA4 banner CTR stood at **6,065 impressions / 27 clicks = `0.45%`**, matching LevelPlay's South Korea banner CTR of **5,672 impressions / 48 clicks = `0.85%`**.
2. **External automated/crawler traffic still appeared independently**
   - Across all three GA4 properties, a single device model (`OnePlus8Pro`, 100% on Android 11) accounted for **1,355 active users** (44.6%–69.8% of total users per project)—yet our warmup gate and installer checks blocked most of them from ever initializing ads.
   - Meanwhile, in the exact same Dec 3–15 window, LevelPlay US reports still showed post-update spikes of **200 banner impressions / 129 clicks (64.50% CTR, $0.00 revenue)** and **27 rewarded impressions / 50 clicks (185.19% CTR, $0.00 revenue)**, mirroring the Nov 14–17 pattern.

---

## 3. Submitting the Second Appeal & Looking Ahead

Four weeks after the initial rejection, on December 16, I compiled these finalized Play stats, live production rollouts, and 13 days of GA4 + LevelPlay telemetry into a concise, data-backed second appeal.

Even with strong evidence, overturning a permanent invalid-traffic ban remains unlikely. That is why my primary monetization across the [live app catalog](https://fadongkwon.com/apps/) ([Google Play developer page](https://play.google.com/store/apps/dev?id=7592901638202677663)) continues to run on **Unity LevelPlay** regardless of the appeal outcome. Even in the best-case scenario of reinstatement, I plan to keep high-touch games on Unity LevelPlay and limit AdMob strictly to low-CTR utility and quiz apps.

More importantly, the past four weeks left every app in the monorepo with permanent, network-agnostic anti-IVT shields and independent telemetry—protecting future revenue no matter which ad network is plugged in.
