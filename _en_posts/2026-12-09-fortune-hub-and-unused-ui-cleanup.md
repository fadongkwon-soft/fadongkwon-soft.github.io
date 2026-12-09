---
title: "Inline Birth-Date Editing, Face-Fortune Fixes, and Removing Unused Hub Points UI"
description: "Adding an inline birth-date editor on the Fortune Hub home screen, fixing Face Fortune button wrapping and canvas height, removing unused points badges across all 14 hubs, and adding a Beginner tier to Gomoku."
date: 2026-12-09 15:00:00 +0900
categories: [Devlog, Game]
pin: false
image:
  path: /assets/img/20261209_fortune-hub-and-unused-ui-cleanup/cover.jpg
  alt: Summary cover for Fortune Hub UX improvements and unused UI cleanup
permalink: /posts/fortune-hub-and-unused-ui-cleanup/
alt_url: /ko/posts/fortune-hub-and-unused-ui-cleanup/
tags: [ui, game-dev, web-play, solo-developer, devlog]
---

Shipping new titles is exciting, but removing friction and visual clutter is what makes existing apps feel polished. This round focused on smoothing out everyday UX rough edges across our Fortune Hub, Face Fortune, and all 14 hub apps.

## 1. Inline birth-date editor on the Fortune Hub

Users often open [Fortune Hub](https://fadongkwon.com/play/hub-fortune/) not just for themselves, but to check a partner's or friend's reading right after. Having to leave the main screen to edit a birth date broke that flow.

- I added an **inline birth-date editor** directly on the Fortune Hub home screen so users can tweak the date and immediately jump into any fortune mini-app with the updated info.

## 2. Fixing Face Fortune result layout clipping

On narrow viewports, [Face Fortune](https://fadongkwon.com/play/face-fortune/) had two visual glitches on the result screen: the detail button wrapped and clipped its label, and the result canvas height didn't match the container cleanly. Both layout issues are now resolved and deployed to web play as well.

## 3. Removing unused hub points UI & polishing game details

An early hub points badge and toast notification had been sitting in all 14 hubs with no real redemption loop—leaving players wondering what the points were for.

- **Cleaner hub chrome:** I removed the unused points badge and toast across every hub app and redeployed the web builds so the home screen stays focused on the games.
- **Small gameplay upgrades:** Updated [Pixel Pong](https://fadongkwon.com/play/pixel-pong/)'s score labels for clarity, and added a gentler **Beginner** AI difficulty to [Gomoku](https://fadongkwon.com/play/gomoku/) for first-time players.

> Cutting dead UI is often a bigger UX win than adding a new widget. Every hub screen now feels lighter and easier to scan.
{: .prompt-info }
