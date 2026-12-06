---
title: "Opening All 120 Web Apps on /play/ with a Free Demo Gate"
description: "Expanding our web play showcase from 30 trial titles to all 106 standalone apps and 14 hub apps (120 total) on /play/, complete with a demo-to-store QR gate, desktop UX polish, category filters, and Search Console indexing."
date: 2026-12-07 00:10:00 +0900
categories: [Devlog, Platform]
pin: false
image:
  path: /assets/img/20261207_web-play-120-apps-and-demo-gate/cover.jpg
  alt: Summary cover for opening 120 web apps on /play/ with a free demo gate
permalink: /posts/web-play-120-apps-and-demo-gate/
alt_url: /ko/posts/web-play-120-apps-and-demo-gate/
tags: [ui, webview, seo, solo-developer, devlog]
---

Until recently, Fadongkwon Soft's games and utilities were only playable after installing them on Google Play or opening them inside Toss. Yet if someone lands on a blog post or finds us via search, letting them play a round directly in the browser lowers the friction dramatically. After testing the waters with 30 titles, I rolled out **all 106 standalone apps and 14 hub apps—120 playable titles in total**—on [/play/](/play/).

## 1. A free demo gate instead of web ads

Rather than wiring web ad networks into 120 browser builds, I split the experience cleanly by app type:

- **Ad-supported apps (92 standalone + 13 hubs):** Visitors can play freely right up to the point where an ad-gated continue or reward would trigger, at which point a **free demo gate** appears instead of a fake ad prompt.
- **Ad-free kids & learning apps (14 standalone + 1 hub):** Titles like Hangul, Math, and English Monsters have no ads or IAPs on mobile, so they remain completely unrestricted on the web as well.
- **QR codes for desktop visitors:** Many web visitors browse from a desktop. Inside the demo gate modal, I paired the Google Play and Toss store links with a **scannable QR code** so desktop players can jump straight onto their phone in seconds.

## 2. Polishing the mobile-first builds for desktop browsers

Running portrait mobile WebView games on a desktop monitor quickly exposed rough edges, so I addressed them alongside the 120-app rollout:

- **Keyboard controls:** Arcade and action titles that benefit from arrow keys or spacebar input now respond smoothly on desktop keyboards.
- **Fixing nested scrollbars:** Some result screens had an inner scrollable card inside an already scrollable container, creating double scrollbars. I unified them into a single outer scroll and applied a thin, consistent desktop scrollbar style across the shared UI package.
- **Card grid with categories and live search:** A flat list of 120 items is exhausting to scroll. I rebuilt `/play/` as a responsive multi-column card grid featuring top-level tabs (**All 120 · Education 18 · Hub Apps 14 · Standalone 88**), color-coded category badges, live keyword search, and sub-genre filters.
- **Linking existing blog posts:** I connected `/play/` launch buttons across **156 previously unlinked Korean/English app posts** and **28 hub posts** so readers can jump straight from an article into the game.

## 3. Queuing 725 sitemap URLs for Google Search Console

Adding 120 playable web pages pushed our total sitemap to **725 URLs**. Because Google Search Console offers no general bulk-indexing API, I ran a full inspection pass across the sitemap to identify unindexed pages and fed the new `/play/` routes into our daily quota-aware indexing queue.

> Treating web play as a 10-second showcase rather than a full ad-monetized clone kept the architecture light while turning blog traffic into a direct funnel for Google Play and Toss.
{: .prompt-info }
