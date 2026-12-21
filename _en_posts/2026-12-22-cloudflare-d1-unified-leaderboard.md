---
title: "Building a Unified Online Leaderboard for 57 Games on Cloudflare Workers + D1"
description: "How I moved beyond Android-only Play Games Services by building a shared serverless leaderboard on Cloudflare Workers and D1, connecting Google Play, Apps in Toss, and web play across 57 games and 10 hubs."
date: 2026-12-22 00:02:00 +0900
categories: [Devlog, Architecture]
pin: false
image:
  path: /assets/img/20261222_cloudflare-d1-unified-leaderboard/cover.jpg
  alt: Isometric editorial illustration of cloud network nodes connecting a smartphone, desktop browser, and game controller around a golden trophy podium
permalink: /posts/cloudflare-d1-unified-leaderboard/
alt_url: /ko/posts/cloudflare-d1-unified-leaderboard/
tags: [cloudflare, leaderboard, web-play, solo-developer, dev-log]
---

Until recently, online leaderboards across my games relied on Google Play Games Services. That worked smoothly inside Android apps, but players launching instant [web play](/games/) versions in a browser—or opening mini-apps inside Toss—had no way to compete on the same scoreboard. Scores were fragmented across three environments.

To solve this, I built a **unified online leaderboard platform shared across Google Play, Apps in Toss, and web play**, and rolled it out across 57 standalone games and 10 hub apps in one sweep.

## Why Cloudflare Workers + D1

When a solo developer maintains over a hundred apps, server maintenance and fixed monthly bills are the biggest blockers. Pairing **Cloudflare Workers with D1 (serverless SQLite)** fit the workload cleanly:

| Factor | Why it fit |
| --- | --- |
| Edge latency | Fast responses for both Korean and global web/app players without managing regional servers |
| Zero server ops | Simple code deploys and SQL migrations with no instance patching or uptime babysitting |
| Cost efficiency | Easily handles score submissions and top-N queries for 57+ games at minimal cost |
| Clean data model | Relational indexes map naturally to per-game modes, difficulties, and player rank lookups |

## Rolling it out across 57 games via shared packages

Writing custom API calls and leaderboard modals per game would never scale. Instead, I placed the leaderboard client in the shared platform package and the ranking bottom-sheet inside the shared UI package so individual games only hook into a single submit call.

- **Server-side validation**: Every submission checks score bounds, sort order (higher-is-better scores vs. lower-is-better reaction times), and request signatures to filter out tampered payloads.
- **Difficulty-separated boards**: Games with distinct modes—such as 5×5, 10×10, and 15×15 Nonogram puzzles—keep separate boards so players compete fairly within each tier.
- **Automatic score unit formatting**: The shared sheet formats points, milliseconds (`ms`), seconds, streaks, and levels consistently based on each game's metadata.
- **Cleaner UI**: Removed duplicate "full rankings" buttons inside the leaderboard sheet so players reach the live board in a single tap.

## Try posting a score right now

You can test the unified leaderboard directly in your browser without installing anything. Finish a quick round in any of the games below and submit a nickname to appear alongside mobile players:

- **[Play Reaction Challenge](https://fadongkwon.com/play/reaction/)** — Millisecond (`ms`) reflex rankings
- **[Play Nonogram](https://fadongkwon.com/play/nonogram/)** — Difficulty-separated clear-time boards
- **[Play Breakout](https://fadongkwon.com/play/breakout/)** — High-score competition
- **[Browse All Games](/games/)** — Live across 57 games and 10 hubs

Every new game going forward inherits the shared leaderboard automatically from day one.
