---
title: "Preemptively Integrating Play Age Signals API Across 129 Apps and Batch AAB Releases"
description: "After receiving Google Play's notice on US and Brazil age assurance laws, I integrated Play Age Signals API (0.0.6) into the shared Android wrapper ahead of schedule, audited all 129 apps in registry/apps.csv, and shipped Batch 9 (10 Release AABs)."
date: 2026-12-04 00:50:00 +0900
categories: [Devlog, Engineering]
tags: [google play, android, app launch, automation, policy update, solo developer, dev log]
pin: false
image:
  path: /assets/img/20261204_play-age-signals-and-129-apps-batch/cover.png
  alt: Summary cover for Play Age Signals integration and 129-app batch management
permalink: /posts/play-age-signals-and-129-apps-batch/
alt_url: /ko/posts/play-age-signals-and-129-apps-batch/
---

Once you manage more than 100 apps, the scariest scenario is **scrambling to patch and rebuild all of them right before a platform deadline**. When a Google Play email arrived regarding upcoming US and Brazil age-assurance laws, I decided to bake the integration into our shared Android wrapper immediately so every future batch release picks it up automatically.

## 1. Reviewing the Play Age Signals API notice—and shipping early

On November 26, Google Play sent an update about the **Play Age Signals API (Beta)** ahead of California AB 1043 and Brazil's Digital ECA taking effect in January 2027.

Although adopting the API isn't mandatory yet, waiting until the deadline with 100+ apps is asking for trouble. Instead, I wired it straight into the shared Android wrapper:

- **Kids flavors (`adsStubFlavors`, 4 apps):** Already strip ad SDKs, Firebase Analytics, and billing completely, so no changes were needed.
- **Shared Android wrapper:** Integrated `com.google.android.play:age-signals` (`0.0.6`) and added underage protection branches across **AdMob, MAX, LevelPlay, UMP, and Firebase Analytics** in one shared location.
- Verified compilation across representative flavors (`mathMonsters`, `amazons`, `juiceSpinner`) and committed it, so every future app build inherits it automatically.

## 2. Auditing all 129 apps in `registry/apps.csv`

On December 1, I also ran a full cross-check against [apps.csv](file:///d:/Workspace/Github/fadongkwon-soft.github.io/apps.csv) to make sure no finished app was sitting unpublished:

- **`registry/apps.csv` (129 apps):** **129/129 marked `play=1`** (0 missing).
- **`hubs/` and certification CBT apps:** All `play=1`.
- **Intentional hold (1 app):** `games/festival-calendar` was paused on Nov 13 due to sparse upcoming public-data festivals and replaced by `forest-map`.
- **Web-only (2 apps):** `korean-history-quiz` and `nursing-past-quiz` remain web-only on `fadongkwon.com`.

## 3. Building, verifying, and uploading Batch 9 (10 Release AABs)

Following the PC migration restore (`61ba4e5b`), queued updates have been rolling out in 10-app batches. In **Batch 9** on December 3, all 10 Release AABs (including `museum-map`, `name-lotto`, and `nonsense-quiz`) passed automated build and signing checks (`ALL_OK: True`) and uploaded straight to Google Play production.

> At 100+ apps, **"we'll patch it when we have to"** is the most expensive debt you can carry. Putting policy hooks into shared code early lets routine batch releases do the rollout work for you.
{: .prompt-info }
