---
title: "Running 10 Bilingual SNS Channels Simultaneously with 6-Language YouTube Subtitles"
description: "Expanding our social automation to YouTube Shorts and Instagram Reels, separating Korean and English browser profiles for 10 total channels, and automating 6-language subtitle uploads on YouTube."
date: 2026-12-09 10:00:00 +0900
categories: [Automation, Engineering]
pin: false
image:
  path: /assets/img/20261209_global-ten-channel-sns-automation/cover.png
  alt: Summary cover for 10 bilingual SNS channels and 6-language subtitle automation
permalink: /posts/global-ten-channel-sns-automation/
alt_url: /ko/posts/global-ten-channel-sns-automation/
tags: [automation, marketing, workflow, solo-developer, devlog]
---

Building on our initial 3-channel Korean routine (Threads, TikTok, X), I expanded the publishing pipeline to **YouTube Shorts** and **Instagram Reels**, then mirrored all five platforms with dedicated English channels—bringing the setup to **10 active social channels** managed by one developer.

## 1. Splitting Korean and English accounts cleanly

Mixing Korean and English uploads on the same account confuses recommendation algorithms and fragments audience retention. Instead, each platform uses its cleanest native separation method:

| Platform | English Account Strategy | Key Practice |
|---|---|---|
| **YouTube** | **Brand Channel** under the existing Google account | One-click switching + multi-language CC tracks |
| **Instagram & Threads** | Native **multi-profile** addition | Creating the English IG profile links Threads automatically |
| **TikTok** | Dedicated English account | 100% English bio, captions, and hashtags |
| **X (Twitter)** | Dedicated English account | Short developer note under 95 chars + video |

## 2. Isolating Korean and English automation sessions

Switching accounts inside a single browser profile frequently triggers re-authentication prompts. To prevent session collisions, I split the automation environment into two independent browser profiles running on separate local debugging ports—one permanently signed into all 5 Korean channels, and the other signed into all 5 English channels.

- Both profiles can run side by side without touching each other's cookies.
- Whenever a new episode is ready, each platform receives its language-matched video cut and natural, first-person developer caption.

## 3. Automated 6-language YouTube subtitles

To reach viewers beyond English-speaking regions without re-dubbing every language, the global YouTube pipeline automatically generates and uploads **six subtitle tracks** (English, Korean, Japanese, Spanish, Portuguese, and Indonesian) right after the video goes live.

> Producing just two master video cuts (KO/EN) while automating 10-channel distribution and 6-language subtitles turns global short-form promotion into a repeatable solo workflow.
{: .prompt-info }
