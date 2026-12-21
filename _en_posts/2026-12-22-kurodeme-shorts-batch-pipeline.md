---
title: "Scaling Kurodeme Shorts: A Batch Production Pipeline for Episodes 5–13"
description: "Building on Episodes 1–4, I automated gameplay capture, 2-pass 3D animation and cover generation, bilingual video assembly, and automatic website linking for the next 9 Kurodeme Shorts episodes."
date: 2026-12-22 00:37:00 +0900
categories: [Kurodeme Shorts, Automation]
pin: false
image:
  path: /assets/img/20261222_kurodeme-shorts-batch-pipeline/cover.jpg
  alt: Bright 3D illustration of four adorable Black Moor goldfish peeking from a sunlit desktop aquarium toward a miniature film clapperboard, cinema camera, and glowing filmstrips
permalink: /posts/kurodeme-shorts-batch-pipeline/
alt_url: /ko/posts/kurodeme-shorts-batch-pipeline/
struct_exempt: [links]
tags: [kurodeme, shorts, ai-video, automation, solo-developer]
---

My 3D short-form series starring the four Black Moor goldfish next to my desk (Inky, Flip, Mochi, and Bubbles) has now reached four published episodes—from [Ep. 1 Number Fishing](/posts/kurodeme-ep01-lotto-fishing/) through [Ep. 4 Tarot Fortune](/posts/kurodeme-ep04-tarot/).

After producing four episodes by hand, one lesson stood out: **manually recording gameplay, generating individual cuts, and editing one episode at a time quickly burns out before Episode 10**. For the next batch—**Episodes 5 through 13 (9 episodes)**—I built a resumable batch production pipeline.

## Upcoming lineup: Episodes 5–13

| Episode | Featured App | Highlight |
| --- | --- | --- |
| Ep. 5 | Bubble Pop | Chain-reaction bubble combos |
| Ep. 6 | Stretch Routine | Watching the developer's stretch timer |
| Ep. 7 | Penalty Roulette | Dramatic wheel-spin results |
| Ep. 8 | Merge Diner | Merging tasty snacks on a grid |
| Ep. 9 | Whack-a-Mole | Rapid-fire reflex taps |
| Ep. 10 | Shell Game | Tracking the ball under shuffling cups |
| Ep. 11 | Tower Stack | Nerve-wracking block stacking |
| Ep. 12 | Memory Card | Matching 4×4 card pairs |
| Ep. 13 | Hoop Shot | Swipe-to-shoot basketball streaks |

## Three-stage batch pipeline

### 1. Automated capture of 18 bilingual gameplay clips
- Launches all 9 web apps locally and records **7-second vertical gameplay clips in both Korean and English (18 clips total)** using browser automation.
- Scripted taps, swipes, and key presses capture authentic live gameplay directly into Cut 3 of every episode.

### 2. Two-pass AI generation with full resume support
- **Pass 1 (9:16 vertical)**: Generates all 4 animated 3D cuts per episode and immediately renders the final Korean and English Shorts videos as soon as an episode's cuts finish.
- **Pass 2 (16:9 widescreen)**: Switches aspect ratio once at the end to generate clean 16:9 blog cover illustrations for all 9 episodes in a single run.
- **Zero wasted work on retries**: Existing images, video clips, and rendered outputs are automatically skipped, making interruptions painless to resume.

### 3. Automatic website integration
Alongside the video pipeline, I updated the website so every newly published Kurodeme Shorts post **automatically wires itself across the site**:

- Cards on [Games](/games/) and [Apps](/apps/) automatically gain a **Shorts link button** whenever an episode exists for that app.
- Each app's Korean and English introduction page automatically displays a **Kurodeme Shorts section with the embedded YouTube video and episode links**.

## Catch up on published episodes

Episodes 5 through 13 will roll out on YouTube and the site as each finishes final review. You can watch Episodes 1–4 right now:

- **[Browse All Kurodeme Shorts](/shorts/)**
- **[Ep. 1 Number Fishing](/posts/kurodeme-ep01-lotto-fishing/) · [Ep. 2 Marble Race](/posts/kurodeme-ep02-marble-race/) · [Ep. 3 Reaction](/posts/kurodeme-ep03-reaction/) · [Ep. 4 Tarot Fortune](/posts/kurodeme-ep04-tarot/)**
