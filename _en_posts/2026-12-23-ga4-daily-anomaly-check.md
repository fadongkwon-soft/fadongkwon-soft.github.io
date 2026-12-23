---
title: "Midnight GA4 Anomaly Checks: Separating Real Users From Noise Across 109 Apps"
description: "How I extended my solo-developer monitoring pipeline with a nightly GA4 anomaly check that filters bot and non-Play traffic and prevents alert fatigue."
date: 2026-12-23 20:20:00 +0900
categories: [Devlog, Automation]
permalink: /posts/ga4-daily-anomaly-check/
alt_url: /ko/posts/ga4-daily-anomaly-check/
image:
  path: /assets/img/20261223_ga4-daily-anomaly-check/cover.jpg
  alt: "Warm midnight-indigo and peach-gold illustration of a cozy desk beside a crescent moon window with a glass radar dome gently sweeping calm data waves"
tags: [automation, GA4, Firebase, anomaly detection, solo developer]
---

When you operate more than 100 apps, **raw top-line user counts can quietly mislead you**. Once bot activity, unusual device models, or non-Play installs sneak in, your DAU, ARPDAU, and impressions per user all start telling the wrong story.

Building on my [daily solo-dev operations pipeline](/posts/solo-dev-daily-ops-automation/), I upgraded my **Firebase Analytics (GA4) anomaly check** to filter noisy traffic automatically and run every night at midnight.

## 1. Filtering Bot & Non-Play Traffic Automatically

I added **install source** and **trust state** dimensions to the daily device-watch collector so known suspicious models and untrusted install paths get grouped cleanly out of the baseline. On the dashboard, a single **exclude bot / non-Play** toggle lets me compare raw vs. clean numbers side by side.

On a recent 7-day window across **109 apps**, the gap was eye-opening:

| Metric | Raw Traffic | Clean Estimate (Excl. Bot / Non-Play) |
| --- | --- | --- |
| Avg. Daily Active Users | 279.1 | **76.3** *(+23.0% WoW)* |
| ARPDAU | ₩2.4 | **₩8.9** |
| Impressions per User | — | **9.86** |

Raw totals made monetization look strangely weak. Once roughly 72.7% of non-Play/bot noise was filtered out, the **real Play user behavior and revenue efficiency** became crystal clear.

## 2. Alert Deduplication to Prevent Fatigue

Automated checks quickly fail if they keep repeating yesterday's alert every morning. By storing a fingerprint state for each anomaly, the nightly summary highlights **newly detected or worsening issues** instead of crying wolf over already-acknowledged items.

## 3. Scheduled for Midnight (00:00 KST)

Because my PC is usually still awake around midnight, I scheduled the automated run for **00:00 Asia/Seoul**. Collection, filtering, and report generation finish overnight so the next morning starts with clean, trustworthy numbers.
