---
title: "Upgrading Play Games Services v2 SDK to 22.1.0 and Fixing App Initialization"
description: "Upgrading our shared Android shell to Google Play Games Services v2 SDK 22.1.0, moving SDK initialization into Application.onCreate as recommended, and shipping Sky Jump and Breakout first."
date: 2026-12-09 14:00:00 +0900
categories: [Devlog, Engineering]
pin: false
image:
  path: /assets/img/20261209_pgs-v2-sdk-upgrade-and-init/cover.jpg
  alt: Summary cover for Play Games Services v2 SDK 22.1.0 upgrade
permalink: /posts/pgs-v2-sdk-upgrade-and-init/
alt_url: /ko/posts/pgs-v2-sdk-upgrade-and-init/
tags: [google-play, android, debugging, solo-developer, devlog]
---

While upgrading **Google Play Games Services (PGS) v2 SDK** to **22.1.0** across our shared Android shell, I also refactored where the SDK initializes so it strictly follows Google's lifecycle guidelines.

## 1. Moving initialization to `Application.onCreate`

The PGS v2 documentation recommends calling `PlayGamesSdk.initialize(this)` once inside `Application.onCreate()` rather than inside an individual `Activity`.

- Moving it out of the activity eliminates edge cases when an activity recreates on configuration changes or background resume.
- By adding a lightweight custom `Application` subclass in the shared shell and wiring it in the Android manifest, every single app flavor—over 100 games and hubs—inherits the exact same initialization path automatically.

## 2. Cleaning the bridge and verifying on live releases

Alongside the SDK bump, I simplified the native-to-WebView Play Games bridge so sign-in and leaderboard calls stay clean and predictable.

- **Canary rollout:** Rather than pushing every app blindly, I built and shipped **[Sky Jump](https://fadongkwon.com/play/sky-jump/) (1.2.3)** and **[Breakout](https://fadongkwon.com/play/breakout/) (1.2.4)** to Google Play first to verify sign-in and leaderboard stability in production.
- Every subsequent Android release from the monorepo now gets PGS v2 22.1.0 out of the box with zero per-app changes.

> One of the biggest payoffs of a shared-shell monorepo is that a single afternoon of SDK hygiene immediately upgrades stability across the entire catalog.
{: .prompt-info }
