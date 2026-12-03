---
title: "Analyzing the Engine Simulator Viral Webinar and Relaxing Review Gates Across 4 Games"
description: "Key takeaways from Apps in Toss's '600K Views in 5 Days: How Engine Simulator Went Viral' webinar, followed by relaxing review gates and polishing UX across 4 live games—Janggi, Quick Go, Make 10, and Gomoku—on the same day."
date: 2026-12-04 00:20:00 +0900
categories: [Devlog, Platform]
pin: false
image:
  path: /assets/img/20261204_engine-sim-webinar-and-review-gate/cover.png
  alt: Summary cover for Engine Simulator webinar analysis and review gate relaxation
permalink: /posts/engine-sim-webinar-and-review-gate/
alt_url: /ko/posts/engine-sim-webinar-and-review-gate/
tags: [apps in toss, toss, mini app, in-app review, game, solo developer, dev log]
---

On November 27, Apps in Toss sent out the replay link for their webinar: **"600K Views in 5 Days: How Did Engine Simulator Go Viral?"** Since I missed the live session, I reviewed the replay and materials, extracted what applied to my own games, and shipped updates across four apps the very same night.

## 1. The main takeaway from the webinar

Comparing the viral case study against my board and puzzle games, the first thing that stood out was **early-session friction**.

- Interrupting players with review prompts or extra popups before they experience the core loop breaks immersion right when curiosity is highest.
- Letting the gameplay flow smoothly and only asking for a rating at natural, low-friction moments preserves retention while keeping feedback positive.

## 2. Immediate changes shipped across 4 apps (`825dd785`)

Right after reviewing the webinar, I opened the four core board and puzzle titles—**Janggi**, **Quick Go**, **Make 10**, and **Gomoku**—and bundled review-gate relaxation with UX polish in a single pass.

- **Target apps (4):** `Janggi`, `Quick Go`, `Make 10`, `Gomoku`
- **Key updates:**
  - Relaxed the **in-app review gate** conditions on `Janggi`, `Quick Go`, and `Make 10` so early play isn't interrupted.
  - Cleaned up small **UX friction points** in `Make 10` and `Gomoku`.
- **Git commit:** `825dd785` (8 files updated).

## 3. Same-day build, approval, and live rollout

I built all four Toss `.ait` bundles sequentially, uploaded them, and submitted them for review. All four passed approval quickly and went live between **00:22 and 00:25 KST on November 29, 2026**, verified via `bundle_get_live_version`:

| App | App ID | Live Version | Released At (KST) |
|---|---|---|---|
| **Janggi** | `81787` | `20261128-12` | `2026-11-29 00:22:59` |
| **Quick Go** | `84936` | `20261128-10` | `2026-11-29 00:23:42` |
| **Make 10** | `81498` | `20261128-7` | `2026-11-29 00:24:15` |
| **Gomoku** | `73448` | `20261128-37` | `2026-11-29 00:24:55` |

> Good ideas from a webinar rarely survive if they just sit in a notes file. The biggest advantage of a solo developer is **turning a lesson into a live release on the exact same day**.
{: .prompt-info }
