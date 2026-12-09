---
title: "Running 10 Bilingual SNS Channels Simultaneously with 6-Language YouTube Subtitles"
description: "Expanding our social automation to YouTube Shorts and Instagram Reels, separating Korean and English browser profiles for 10 total channels, and automating 6-language subtitle uploads on YouTube."
date: 2026-12-09 10:00:00 +0900
categories: [Automation, Engineering]
pin: false
image:
  path: /assets/img/20261209_global-ten-channel-sns-automation/cover.jpg
  alt: Summary cover for 10 bilingual SNS channels and 6-language subtitle automation
permalink: /posts/global-ten-channel-sns-automation/
alt_url: /ko/posts/global-ten-channel-sns-automation/
tags: [automation, marketing, workflow, solo-developer, devlog]
---

Building on our initial 3-channel Korean routine (Threads, TikTok, X), I expanded the publishing pipeline to **YouTube Shorts** and **Instagram Reels**, then mirrored all five platforms with dedicated English channels—bringing the setup to **10 active social channels** managed by one developer.

## 1. Splitting Korean and English accounts cleanly

Mixing Korean and English uploads on the same account confuses recommendation algorithms and fragments audience retention. Instead, each platform uses its cleanest native separation method:

| Platform | English Account Strategy | Korean / Global Channel Links |
|---|---|---|
| **YouTube Shorts** | **Brand Channel** under existing Google account | [Korean EP.01](https://youtube.com/shorts/XVjlcFM8c8Q) · [English EP.01](https://youtube.com/shorts/DO9cBDxoCFM) |
| **Instagram Reels** | Native **multi-profile** addition | [@fadongkwon.soft](https://www.instagram.com/fadongkwon.soft/) · [@fadongkwon.en](https://www.instagram.com/fadongkwon.en/) |
| **Threads** | Auto-linked from Instagram multi-profile | [@fadongkwon.soft](https://www.threads.com/@fadongkwon.soft) · [@fadongkwon.en](https://www.threads.com/@fadongkwon.en) |
| **TikTok** | Dedicated English account | [@fadongkwon.com](https://www.tiktok.com/@fadongkwon.com) · Global English account |
| **X (Twitter)** | Dedicated English account | [@FadongkwonSoft](https://x.com/FadongkwonSoft) · [@fadongkwon_en](https://x.com/fadongkwon_en) |

## 2. Isolating Korean and English automation sessions

Switching accounts inside a single browser profile frequently triggers re-authentication prompts. To prevent session collisions, I split the automation environment into two independent browser profiles running on separate local debugging ports—one permanently signed into all 5 Korean channels, and the other signed into all 5 English channels.

- Both profiles can run side by side without touching each other's cookies.
- Whenever a new episode is ready, each platform receives its language-matched video cut and natural, first-person developer caption.

## 3. Automated 6-language YouTube subtitles in action

To reach viewers beyond Korean and English regions without re-dubbing every language, both YouTube Shorts uploads automatically receive **six subtitle tracks** (English, Korean, Japanese, Spanish, Portuguese, and Indonesian). You can open the CC menu directly on the embedded English Short below to see all six languages live:

{% include embed/youtube.html id='DO9cBDxoCFM' %}

> Producing just two master video cuts (KO/EN) while automating 10-channel distribution and 6-language subtitles turns global short-form promotion into a repeatable solo workflow.
{: .prompt-info }
