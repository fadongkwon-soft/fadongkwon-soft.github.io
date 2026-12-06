---
title: "Custom Winner Counts in Marble Race and Syncing Across 4 Platforms"
description: "Replacing the fixed 1/2/3 winner buttons in Marble Race Picker with a custom numeric input and shipping the update simultaneously to Google Play, Toss, hub apps, and web play."
date: 2026-12-07 00:50:00 +0900
categories: [Devlog, Game]
pin: false
image:
  path: /assets/img/20261207_marble-race-custom-winners-multiplatform/cover.jpg
  alt: Summary cover for Marble Race custom winner input and multi-platform sync
permalink: /posts/marble-race-custom-winners-multiplatform/
alt_url: /ko/posts/marble-race-custom-winners-multiplatform/
tags: [google-play, apps-in-toss, ui, solo-developer, devlog]
---

**Marble Race Picker** lets groups drop labeled marbles down a track to pick random winners at meetups, team lunches, and events. Previously, however, the winner count was locked to just three preset buttons: **1, 2, or 3 winners**.

That works for coffee bets, but real events often need 5 or 20 winners at once. To remove that artificial ceiling, I replaced the presets with a **direct numeric input (defaulting to 1)** and rolled the update out across every connected distribution target.

## 1. Custom winner input and cleaner result scrolling

- **Free-form winner count (`1–N`):** Users can now type any target winner count instead of being capped at 3, while keeping `1` as the quick default.
- **Fixing nested result scrollbars:** On web play, the result ranking box had its own inner scrollbar overlapping the outer page scroll; removing that inner constraint unified the whole result view into one smooth scroll.

## 2. Syncing 4 distribution targets in one pass

In a monorepo setup, updating a shared game means updating every bundle that ships it. While Marble Race has no standalone Toss app, it lives in four active targets that were all updated together:

1. **Google Play standalone (`v1.1.3`):** Rebuilt, verified, and submitted to production
2. **Google Play Party Hub (`v1.1.3`):** Rebuilt hub AAB and submitted to production
3. **Toss Party Hub:** Rebuilt web bundle and Toss archive
4. **Web Play (`/play/marble-race/` & Hub Web):** Redeployed immediately for browser visitors

> Making it a standard rule to update standalone, hub, store, and web targets together prevents version drift across platforms.
{: .prompt-info }
