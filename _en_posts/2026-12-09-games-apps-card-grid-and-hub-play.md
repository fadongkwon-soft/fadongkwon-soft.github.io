---
title: "Redesigning Our Games & Apps Directory into Hub-First Card Grids"
description: "Consolidating the redundant PLAY tab, rebuilding /games/ and /apps/ into hub-filtered card grids with Google Play, Toss, and Web Play links, and standardizing 25-question web demos."
date: 2026-12-09 12:00:00 +0900
categories: [Devlog, Platform]
pin: false
image:
  path: /assets/img/20261209_games-apps-card-grid-and-hub-play/cover.jpg
  alt: Summary cover for Games & Apps card grid redesign and hub-first Web Play
permalink: /posts/games-apps-card-grid-and-hub-play/
alt_url: /ko/posts/games-apps-card-grid-and-hub-play/
tags: [web-play, ui, seo, solo-developer, devlog]
---

Once our playable web catalog crossed 120 apps, navigation became the bottleneck. Having separate `Games`, `Apps`, and `PLAY` tabs in the sidebar forced visitors to guess which page actually let them try an app right away.

## 1. Merging PLAY into hub-filtered card grids

I removed the redundant `PLAY` sidebar tab and rebuilt [/games/](https://fadongkwon.com/games/) and [/apps/](https://fadongkwon.com/apps/) as responsive card grids:

- **All three platforms in one card:** Every card exposes direct links to **Google Play**, **Toss**, and **Web Play** (full-width action button) without extra clicks.
- **14 hub-topic filters:** Instead of dumping 120 titles into one flat list, filter chips group everything into 14 hub themes—always placing the all-in-one hub app first in each category.
- **Cleaner hover & click targets:** Single-row clickable cards and fixed hover borders make browsing noticeably faster on both desktop and mobile.

## 2. Finishing the last 9 apps & locking 25-question quiz demos

I deployed the remaining 9 apps so the web catalog has zero gaps, and standardized every quiz and certification web demo to a fixed **25-question preview**—generous enough to test the real experience while giving full-bank learners a clear reason to install the app.

## 3. Fixing empty image sources for HTMLProofer

A couple of party apps rendered an empty image `src` before user interaction, which tripped our CI link/HTML checker (HTMLProofer). Replacing the initial placeholder with a tiny transparent data URI cleared the check cleanly across both standalone and hub builds.

> Our Games and Apps pages are no longer static lists—they now work as a fast, hub-organized launcher for all 120 titles.
{: .prompt-info }
