---
title: "Building the Kurodeme 4-Goldfish Shorts Pipeline: Character IP to Bilingual Episode 1"
description: "How I defined a consistent 4-character Black Moor goldfish IP with a style bible and built an automated pipeline that assembles AI scenes, live app recordings, voiceovers, and bilingual subtitles into Korean and English shorts."
date: 2026-12-09 09:00:00 +0900
categories: [Devlog, Engineering]
pin: false
image:
  path: /assets/img/20261209_kurodeme-shorts-ip-pipeline/cover.png
  alt: Summary cover for Kurodeme 4-goldfish shorts production pipeline
permalink: /posts/kurodeme-shorts-ip-pipeline/
alt_url: /ko/posts/kurodeme-shorts-ip-pipeline/
tags: [marketing, automation, ai-agent, solo-developer, devlog]
---

Raw gameplay clips quickly become repetitive on short-form feeds, yet inventing a brand-new creative concept every day is unsustainable for a solo developer. To solve both problems, I created a recurring character universe—**four Black Moor (Kurodeme) goldfish** living in a sunlit home aquarium—commenting on the tiny web games and apps their human builds.

## 1. Locking down the IP with a style guide

The hardest part of AI-assisted episodic shorts is keeping character faces and visual texture consistent from scene to scene. Before generating Episode 1, I established a strict visual anchor set:

- **Shared style anchor:** Every image prompt reuses the same 3D Pixar + soft clay texture, matte-black scales, glossy telescope eyes, and pastel sunlit aquarium backdrop.
- **Master sheet + solo references:** Group shots reference a 4-fish master sheet, while close-ups attach each character's individual reference portrait.

| Character (EN / KO) | Archetype | Visual Cue | Voice Tone |
|---|---|---|---|
| **Inky / 깜지** | Analytical strategist | Thin gold-rimmed glasses | Calm, crisp baseline |
| **Flip / 파닥** | Impatient challenger | Red cloth sports headband | Fast, high-energy |
| **Mochi / 통통** | Foodie realist | Extra-round belly + tiny green leaf | Laid-back low pitch |
| **Bubbles / 몽글** | Dreamy fortune-lover | Half-sized baby + yellow star hairclip | Dreamy high pitch |

## 2. One master video, two full language editions

Editing separate Korean and English cuts from scratch would double the workload. Because tiny goldfish mouths simply open and close without strict human lip-sync, a single dialogue-free master video works cleanly for both languages:

1. **9:16 master assembly:** Combine 3–4 AI character cuts, one automated live capture of the web app, custom-generated background music, and water-bubble sound effects.
2. **Bilingual voice & subtitle split:** Layer Korean character voices and synced subtitles for the domestic release, and English voices and synced subtitles for the global release.
3. **Episode 1 shipped:** The debut episode features the four goldfish panicking after spotting their human's [Number Fishing](https://fadongkwon.com/play/lotto-fishing/) app—thinking they are about to be fished out of the tank.

> With the visual anchors and automated assembly pipeline locked in, rolling out the rest of Week 1—Marble Race, Calorie Dictionary, Reaction Challenge, and Tarot—comes down to swapping scripts and gameplay captures rather than rebuilding edits from scratch.
{: .prompt-info }
