---
title: "Tuning Billiards Ball Physics from a 4-Star Toss Review in One Day"
description: "How a single user review collected by our midnight scraper led to tuning billiards friction, adding debug logs, and pushing a fresh Toss test bundle the same day."
date: 2026-12-07 00:40:00 +0900
categories: [Devlog, Engineering]
pin: false
image:
  path: /assets/img/20261207_billiards-physics-from-toss-review/cover.jpg
  alt: Summary cover for tuning billiards ball physics from a Toss user review
permalink: /posts/billiards-physics-from-toss-review/
alt_url: /ko/posts/billiards-physics-from-toss-review/
tags: [apps-in-toss, toss, physics, debugging, solo-developer, devlog]
---

Our automated midnight review scraper surfaced a 4-star review on **Fadongkwon Sports Hub** (`73447`) that hit straight to the point:

> *"Everything else is good, but the billiard balls barely roll."*

Even at four stars, that single sentence pinpointed a core game-feel issue inside the hub's billiards mini-game. I jumped straight into tuning the physics and pushed a fresh test bundle to my phone the same day.

## 1. Diagnosing roll damping and adding debug visibility

Inspecting the shot and friction parameters confirmed that rolling damping was slowing balls down too aggressively relative to the power bar input.

- **Smoother roll & power feel:** I adjusted the deceleration curve and shot response so balls glide across the felt naturally instead of stalling early.
- **On-device debug logging:** To verify the tuned shot values directly inside the Toss WebView, I added a concise `[billiards] shoot` log viewable via Toss's built-in Web Debug Tools.

## 2. Same-day test push and shared-code checklist

After rebuilding the web bundle and packaging the Toss archive (`20261207-34`), I uploaded it and sent a test push straight to my Toss app. Because the same billiards module is shared across multiple targets, I also lined up the matching updates:

1. **Toss Sports Hub (`73447`):** Test bundle `20261207-34` pushed for on-device verification
2. **Google Play Sports Hub:** Queued for `v1.2.6` AAB build
3. **Standalone Billiards (Google Play & Toss):** Marked for shared-module sync

> When automated review collection feeds directly into same-day fixes and test pushes, even a solo developer can close the user-feedback loop in hours.
{: .prompt-info }
