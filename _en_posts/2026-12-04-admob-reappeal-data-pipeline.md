---
title: "Building an Evidence Pipeline for a Final AdSense/AdMob Re-Appeal"
description: "Following a rejected appeal, I registered custom dimensions (install_source, trust_state) across three GA4 properties and paired them with Unity LevelPlay API metrics to decide objectively whether a final AdMob re-appeal is viable."
date: 2026-12-04 00:30:00 +0900
categories: [Devlog, Retrospective]
tags: [admob, invalid traffic, analytics, monetization, solo developer, dev log]
pin: false
image:
  path: /assets/img/20261204_admob-reappeal-data-pipeline/cover.png
  alt: Summary cover for building an AdMob re-appeal evidence pipeline
permalink: /posts/admob-reappeal-data-pipeline/
alt_url: /ko/posts/admob-reappeal-data-pipeline/
---

After my previous post ([Google Ads Appeal Rejected](/posts/google-ads-appeal-rejected/)), Android ad revenue was already recovering via Unity LevelPlay. Before closing the book on the suspended AdSense/AdMob account, however, I wanted to evaluate whether a **final re-appeal** was realistic—and whether splitting ad networks between **AdMob (non-game)** and **Unity Ads (games)** made sense if reinstated.

## 1. Checking if we can rebut with data instead of emotion

Resubmitting essentially the same written appeal after a rejection rarely works. Reviewing past email replies alongside Play Console and LevelPlay metrics, the core question was simple: **can we cleanly separate legitimate Play Store traffic from external automated/reviewer bot clicks using hard numbers?**

Instead of rushing another appeal, I set up a **two-week data collection pipeline** first.

## 2. Cross-checking GA4 custom dimensions with LevelPlay API data

On December 2, I put two measurement tracks in place:

1. **Custom dimensions on three GA4 properties (`fdk-play-1/2/3`)**
   - Registered `install_source` (`play` vs `other`/`unknown`) and `trust_state`.
   - This splits `mini_ad_impression` and `mini_ad_click` events by install source and trust state, isolating verified Play Store users from unverified or automated environments.
2. **LevelPlay API comparison dataset**
   - Separated normal `KR` banner traffic (CTR `0.37–0.85%`) from `$0.00` automated/review-bot clicks appearing in `US` and `IN2025` (Android 11) segments to substantiate that invalid clicks originated outside normal user behavior.

## 3. Locking in a December 16 decision checkpoint

Because two weeks of live telemetry are needed for reliable numbers, I prepared [admob-appeal-draft-v2-2026-11-24.md](file:///d:/Workspace/revenue-ledger/admob-appeal-draft-v2-2026-11-24.md) and added `admob-reappeal-evidence-check` to the **T0** section of [execution-checklist.html](file:///d:/Workspace/revenue-ledger/execution-checklist.html).

- **Checkpoint date:** December 16
- **Decision rule:** If the GA4 breakdown and LevelPlay comparison form a compelling rebuttal, submit one final appeal; if the evidence is inconclusive, stay purely on Unity LevelPlay without wasting further cycles.

> The most common mistake in ad-account appeals is writing a longer emotional explanation. The only thing that moves the needle is **cleanly segmented telemetry** that separates real users from automated noise.
{: .prompt-info }
