---
title: "Beyond Ads: Building a Shared Remove-Ads IAP Module for 100+ Apps"
description: "After parting ways with AdSense and AdMob, I built a shared Google Play Billing 8.0 'Remove Ads' module and rolled it out across all non-kids apps without touching individual game code."
date: 2026-12-31 16:00:00 +0900
categories: [Devlog, Engineering]
pin: false
image:
  path: /assets/img/20261231_play-billing-remove-ads-iap/cover.jpg
  alt: Clean 16:9 3D-isometric editorial illustration of a translucent frosted glass shield and golden gem floating over colorful app tiles, clearing away pop-up bubbles in fresh mint and white
permalink: /posts/play-billing-remove-ads-iap/
alt_url: /ko/posts/play-billing-remove-ads-iap/
tags: [in-app-purchase, iap, play-billing, remove-ads, monetization, architecture]
---

Right after writing [my farewell to Google AdSense and AdMob](/posts/google-adsense-admob-goodbye/), one question stood at the top of my list:

**"How do I stop relying on a single ad-revenue stream?"**

The clearest first step was giving users who prefer a clean, uninterrupted experience a fair option: a one-time **"Remove Ads" In-App Purchase (IAP)**. The catch was scale—maintaining over a hundred apps means copy-pasting billing flows and purchase dialogs into every single project simply isn't sustainable.

So on the final day of 2026, I designed and shipped a **shared Remove-Ads IAP architecture** that automatically unlocks across all non-kids apps from one place.

## Architecture: Keep Individual Apps Billing-Agnostic

In a solo-maintained monorepo, coupling billing state to individual games creates an instant maintenance nightmare. I split the responsibilities cleanly into three layers:

1. **Native Android Billing Bridge (Play Billing 8.0):** Integrates Google Play Billing Library 8.0.0 to handle product queries, purchase flows, acknowledgment, and restore. Kids and ad-free apps exclude the billing dependency entirely at the build-flavor level.
2. **Shared Platform State Module:** Tracks billing availability, purchase ownership, and ad-suppression flags on the web layer. Once verified, banner and interstitial calls are bypassed cleanly while staying in sync with the shared hearts and reward state.
3. **Shared Purchase Sheet & Auto-Mount:** Whenever the shared promotion container initializes on a Google Play build, it detects billing support automatically and mounts the **"Remove Ads" entry and bottom sheet**—requiring zero boilerplate inside individual games.

## Phased Rollout: 4 Pilot Apps → 10 → 15 → All Non-Kids Apps

Rather than flipping every switch at once, I rolled it out in tight, verifiable waves:

- **Wave 1 Pilot (4 apps):** Enabled Play Billing 8.0 on two exam quiz apps and two board games (Gomoku and Mini Go) first, verifying end-to-end purchase, restore, and ad-hiding behavior on a real device.
- **Wave 2 Auto-Mount & Batch 1 (10 apps):** Added automatic IAP mounting into the shared promo layer so apps gain the purchase flow without per-app edits, then bumped and prepared the first batch of 10 apps.
- **Wave 3 Batch 2 (15 apps) & Full Non-Kids Rollout:** Expanded to a second batch of 15 apps and opened the billing configuration across every remaining non-kids ad flavor so all future builds inherit Remove-Ads support automatically.

## Looking Ahead to 2027

The portfolio now stands on two healthier legs: **non-intrusive, value-driven rewarded ads** plus a **one-time Remove-Ads option** for players who want a completely clean screen.

In 2027, I'll keep refining localized pricing, purchase UX, and value-first monetization based on real user feedback.

- [Previous post: Saying Goodbye to Google AdSense & AdMob](/posts/google-adsense-admob-goodbye/)
- [Browse the full app catalog](/apps/)
