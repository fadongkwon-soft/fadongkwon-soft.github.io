---
title: "Fixing the First-of-the-Month Revenue Ledger Bug and Auditing 121 App Mappings"
description: "Why revenue-ledger's report.py exited on December 1 when current-month finalized data was empty, how falling back to the latest available month fixed it, and verifying zero unmapped apps across 52 Toss mini-apps and 69 Unity LevelPlay properties."
date: 2026-12-04 01:00:00 +0900
categories: [Devlog, Engineering]
tags: [automation, revenue report, apps in toss, debugging, solo developer, dev log]
pin: false
image:
  path: /assets/img/20261204_revenue-ledger-first-of-month-bug/cover.png
  alt: Summary cover for fixing the first-of-the-month revenue ledger bug
permalink: /posts/revenue-ledger-first-of-month-bug/
alt_url: /ko/posts/revenue-ledger-first-of-month-bug/
---

On the morning of December 1, running `D:\Workspace\revenue-ledger\update.cmd` failed at the final reporting step. Because I had recently wired in Unity LevelPlay, I initially suspected the new integration—but it turned out to be a classic **first-of-the-month boundary bug** in the existing script.

## 1. Why `report.py` crashed only on the 1st of the month

The bug came from how finalized dates collided with the default month filter:

1. On `2026-12-01`, both Toss and LevelPlay had finalized entries in [ledger.csv](file:///D:/Workspace/revenue-ledger/ledger.csv) only through **yesterday (`2026-11-30`)**.
2. Running [report.py](file:///D:/Workspace/revenue-ledger/report.py) without arguments defaulted to the current month (`2026-12`), found zero rows, and called `sys.exit(...)` immediately.
3. That prevented execution from ever reaching `summary()` (which prints the trailing 14-day revenue table).

**The fix:** When no month argument is passed and the current month has no rows yet, `report.py` now falls back automatically to the latest month present in the ledger (`2026-11`). Re-running it cleanly generated `report.md` and the 14-day summary (`79,089 KRW` Toss + `5,037 KRW` Play = `84,126 KRW` total for Nov 17–30).

## 2. Auditing 52 Toss apps and 69 LevelPlay properties

While inspecting the pipeline, I also verified that no newly launched apps were silently dropped:

- **Apps in Toss (52 apps):** Full per-app query check confirmed zero missing apps.
- **Unity LevelPlay (69 properties):**
  - `levelplay_fetch.py` queries the account-wide `/mediation/applications/v6/stats` endpoint rather than looping per app, so new apps can't be skipped at fetch time.
  - Checked all 69 `android/levelplay-*.properties` files against `ledger_lib.app_alias()` and confirmed **69/69 mapped (`Unmapped: 0`)**.
  - Cross-checking Nov 28–30 (`0 new, 97 updated`, 0 unmapped warnings) matched 2,046 impressions / \$0.55 (~734 KRW) to the won.

> Whenever a pipeline **ingests through yesterday** while a report **defaults to the current month**, it will trip on the 1st of every month. Adding a simple fallback keeps January 1 quiet as well.
{: .prompt-info }
