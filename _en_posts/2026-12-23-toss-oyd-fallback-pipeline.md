---
title: "Designing a Try-New, Auto-Fallback Data Pipeline for API Migrations"
description: "Instead of waiting for a platform's new data API to go live or breaking daily syncs early, I built a lightweight probe-and-fallback collector that switches automatically the day the new endpoint turns on."
date: 2026-12-23 19:50:00 +0900
categories: [Devlog, Automation]
permalink: /posts/toss-oyd-fallback-pipeline/
alt_url: /ko/posts/toss-oyd-fallback-pipeline/
image:
  path: /assets/img/20261223_toss-oyd-fallback-pipeline/cover.jpg
  alt: "Isometric architectural illustration in deep cobalt blue and warm coral showing two parallel translucent data pipes and an automatic switch valve redirecting glowing golden orbs"
tags: [automation, data pipeline, fallback, apps-in-toss, solo developer]
---

When an external platform announces a new data API, solo developers usually get stuck between two annoying choices: **migrate early and risk breaking today's sync before the backend is ready, or wait until launch day and scramble to fill missing data.**

After Toss announced its upcoming structured table data layer (OYD), I took a calmer third path: **"try the new API first, and silently fall back to the existing collector if it isn't ready yet."**

## A Single Probe Decides Which Lane Runs

Before running a full sync, the collector sends **one lightweight availability probe**:

1. **Not yet active**: It records the current readiness state and immediately hands off to the existing collector — zero errors, zero interrupted reports.
2. **Active**: It inspects the live column and partition definitions dynamically, paginates cleanly through all rows, and upserts four separate UTF-8 datasets covering daily stats, retention, ad placements, and performance.
3. **Unexpected mid-run failure**: It falls back cleanly to the proven legacy path so today's metrics never end up blank.

The best part? The very day the platform enables the new routing, my daily automation **upgrades itself on the next run** with zero manual deployment.

## Never Average Already-Averaged Metrics

While building the new collector, I made one non-negotiable rule for aggregation accuracy: **never take a plain average of ratios or averages.**

Following the official metric guidance, every rolled-up KPI sums its **numerator and denominator first**, then computes the ratio or weighted average:

- **Ad metrics**: eCPM and completion rate
- **Engagement metrics**: average session duration and retention rate
- **Performance metrics**: weighted average load time and FPS

Treating a 10-impression day the same as a 10,000-impression day distorts reality fast. Weighted aggregation keeps the dashboard honest as traffic grows.

## Calm Transitions Over Last-Minute Scrambles

Adding a thin readiness probe and a safe fallback layer removes the guesswork around external platform rollout dates. It's a tiny piece of defensive engineering, and it's definitely a pattern I'll reuse for every future API migration.
