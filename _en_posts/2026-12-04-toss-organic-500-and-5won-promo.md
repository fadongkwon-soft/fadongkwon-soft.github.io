---
title: "Responding to Toss's 500-Organic-User Ad Policy and Switching 9 Apps to 5-KRW Promotions"
description: "Preparing for Apps in Toss's December 26 in-app ad policy (500 cumulative organic visitors) by building a home-screen shortcut nudge in @mini/platform and replacing 1-KRW promotions with 5-KRW promotions across 9 apps."
date: 2026-12-04 00:10:00 +0900
categories: [Devlog, Platform]
pin: false
image:
  path: /assets/img/20261204_toss-organic-500-and-5won-promo/cover.png
  alt: Summary cover for Toss 500 organic visitor policy and 5-KRW promotion transition
permalink: /posts/toss-organic-500-and-5won-promo/
alt_url: /ko/posts/toss-organic-500-and-5won-promo/
tags: [apps in toss, toss, mini app, in-app ads, promotion, solo developer, dev log]
---

In late November, two major notices (`55579` and `55577`) went up on the Apps in Toss console. The headline rule: **starting December 26, 2026, creating or keeping in-app ads active requires at least 500 cumulative organic visitors**. During the 30-day grace period, I broke down the policy rules, updated our shared platform package, and restructured our promotion strategy.

## 1. Do 1-KRW and 5-KRW promotion visitors count as "organic"?

Checking the [in-app ad policy documentation](https://developers-apps-in-toss.toss.im/guide/monetization/in-app-ad#policy) clarified the exact rule:

- **Excluded channels:** Benefits tab promotions (initial entry), Toss Ads, and Toss-sent promotional notifications or recommendations.
- **Included channels:** All-apps tab, search, recent apps, **home-screen shortcuts**, functional notifications (transactions, consents, reminders), and external traffic (shared links, SNS, search engines).

The key detail is that the threshold is **cumulative**. Even if a user first arrives via a Benefits tab promotion, **if they return later through a home-screen shortcut, recent apps, search, or a functional notification, they count toward the 500 organic visitors**—and once counted, they stay counted. Even if ads pause on December 26 for apps below 500, they resume as soon as the app crosses 500.

## 2. Building a home-screen shortcut nudge around native UI limits

The most direct way to convert promotion traffic into repeat organic visits was encouraging users to add the mini-app to their home screen. However, checking `@apps-in-toss/web-framework` v3.5.0 type definitions and the [navigation bar docs](https://developers-apps-in-toss.toss.im/documentation/common/navigationbar) revealed a technical constraint:

- **WebView JS cannot trigger the OS shortcut prompt directly:** The "Add to Home Screen" option lives inside the native `⋯` menu on the top navigation bar (Toss app `5.246.0+`), with no JS bridge API exposed.
- **Workaround (`home-nudge.ts`):** Instead of fighting the native boundary, I added a Toss-only guidance banner in [home-nudge.ts](file:///d:/Workspace/apps-in-toss-games/packages/platform/src/home-nudge.ts) inside `@mini/platform`:
  - Triggers on visit #1 for `?from=promo` entries and visit #2 for regular entries.
  - Clicking `✕` or `Don't show again` persists `dismissed = true` permanently on that device; only an unanswered auto-close (10 seconds) schedules a 14-day cooldown (up to 3 times).
  - Integrated with `push-consent.ts` and `review.ts` so **at most one prompt/nudge appears per session**, with 27/27 regression tests passing (`home-nudge.test.mjs` and `review.test.mjs`).

## 3. Ending 1-KRW promotions and moving 9 cost-effective apps to 5 KRW

Click-through on our existing 1-KRW promotions had noticeably cooled down. I retired the 1-KRW campaigns and tested raising the reward to **5 KRW** on high-efficiency apps.

Here are the 5-day results (Nov 28 – Dec 2) from the first 4 test apps *(ad revenue compared over the 4 finalized days)*:

| App | Benefits Tab Entry (Daily Avg) | Total DAU (Daily Avg) | 5-KRW Payouts (5 Days) | Ad Revenue (4 Days) |
|---|---|---|---|---|
| **Make 10** | 7.0 → **17.3** | 14.0 → **23.3** | 39 (195 KRW) | 892 KRW |
| **Tarot Fortune** | 7.0 → **11.5** | 8.8 → **13.3** | 36 (180 KRW) | 263 KRW |
| **Reaction Challenge** | 6.3 → **10.8** | 26.3 → **42.5** | 28 (140 KRW) | 1,312 KRW |
| **Saju Lotto** | 4.0 → **10.0** | 6.3 → **11.3** | 3 (15 KRW) | 41 KRW |
| **Total** | **24.3 → 49.5** | — | **106 (530 KRW)** | **2,508 KRW** |

Spending just **530 KRW** over 5 days roughly doubled Benefits tab entries, while 4-day ad revenue (2,508 KRW) covered 4.7× the promotion cost. Seeing how low the burn rate was, on December 2 I pushed live releases and launched 5-KRW promotions (5,000 KRW budget each) for **Hangul Word** (`hangul-word`), **Janggi** (`janggi-classic`), and **2048** (`game-2048`), bringing **9 apps total** (including `Gomoku` and `Tap Bird`) onto the 5-KRW setup.

## 4. Bonus check: Non-game mini-app age rating pilot (`55629`)

Around the same time (Nov 30), Toss posted notice `55629` announcing a pilot to expand non-game mini-apps from 19+ only to ages **14+** (All Ages / 15+).

- Partners cannot edit this directly in the console (`minAge: 19` by default); Toss assigns the rating during review.
- Among our non-game apps, 8 quiz, utility, and light tarot apps (`Certificate Quiz`, `Tarot Fortune`, etc.) qualify for teen exposure, while 4 lotto prediction apps (`Saju Lotto`, `Star Lotto`, etc.) remain 19+.
- To avoid having an All-Ages candidate pulled up to 19+, I made sure not to place lotto cross-promotion banners inside quiz or tarot apps.

> Whenever a platform policy shifts, checking the exact threshold rules (500 cumulative visitors) and SDK boundaries (native `⋯` menu) first lets you respond cleanly through shared packages and controlled promotion budgets.
{: .prompt-info }
