---
title: "Adding X to Our Midnight Automation: A 3-Channel SNS Pipeline"
description: "Expanding our automated midnight marketing routine beyond Threads and TikTok by launching a new X (Twitter) account and scheduling 2 daily video posts."
date: 2026-12-07 00:30:00 +0900
categories: [Automation, Engineering]
pin: false
image:
  path: /assets/img/20261207_x-automation-three-channel-sns/cover.jpg
  alt: Summary cover for 3-channel midnight SNS automation pipeline
permalink: /posts/x-automation-three-channel-sns/
alt_url: /ko/posts/x-automation-three-channel-sns/
tags: [automation, marketing, solo-developer, devlog]
---

Maintaining daily promotion across more than 100 apps as a solo developer is impossible by hand. After setting up automated midnight posting for **Threads (5 posts/day)** and **TikTok (2 posts/day)**, I added **X (formerly Twitter)** as our third automated social channel.

## 1. Account setup and first live test

Because X signup involves email/phone verification and anti-bot checks, I created and configured the account manually before handing off posting to the browser-automation session.

- **Warming up the profile first:** Posting external links from a blank account on day one is a quick way to trigger automated locks. Before enabling the schedule, I filled in the avatar, bio, and official website (`fadongkwon.com`).
- **Clean first test:** Running a single test with our **Gomoku** reel video (`gomoku.mp4`) succeeded on the first try, confirming both the `Your post was sent.` toast and the live timeline entry.
- **Deduplication log:** Each posted app is recorded so the daily scheduler skips anything already shared.

## 2. The complete midnight routine

Every night shortly after midnight, the automation suite runs five independent jobs without manual intervention:

| Channel / Task | Daily Quota | Core Action |
|---|---|---|
| **Threads** | **5 posts** | Pick top-earning unposted apps → publish with video/image |
| **TikTok** | **2 posts** | Pick unposted apps with reels → upload via TikTok Studio |
| **X (New)** | **2 posts** | Daily at `00:10` → publish video-attached post for unposted apps |
| **Toss Reviews** | Full sync | Scrape new ratings/reviews and update our ledger dashboard |
| **GSC Indexing** | Daily limit | Submit next batch of unindexed URLs from our sitemap queue |

> Once the core pattern—*pick top unposted app → attach media → log published ID*—is solid, onboarding a new social platform takes minimal extra effort.
{: .prompt-info }
