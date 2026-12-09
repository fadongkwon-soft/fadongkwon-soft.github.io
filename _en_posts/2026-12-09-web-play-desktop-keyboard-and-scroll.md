---
title: "Making Mobile Web Games Feel Native on Desktop: Keyboard Controls and Nested Scroll Fixes"
description: "Adding PC keyboard controls to Left-Right, Tower Stack, and Sudoku, and removing nested scroll traps with slimmer scrollbars in Marble Race's web results view."
date: 2026-12-09 16:00:00 +0900
categories: [Devlog, Engineering]
pin: false
image:
  path: /assets/img/20261209_web-play-desktop-keyboard-and-scroll/cover.jpg
  alt: Summary cover for desktop keyboard controls and nested scroll fixes in web play
permalink: /posts/web-play-desktop-keyboard-and-scroll/
alt_url: /ko/posts/web-play-desktop-keyboard-and-scroll/
tags: [web-play, ui, game-dev, solo-developer, devlog]
---

Opening 120 playable web builds on `/play/` naturally brought in far more desktop visitors. Mobile-first touch games technically work with a mouse, but playing a few rounds on a laptop immediately exposes where desktop ergonomics fall short.

## 1. Adding keyboard controls to three fast-input games

I started with the games where clicking back and forth with a mouse felt slowest:

- **[Left-Right](https://fadongkwon.com/play/left-right/):** Arrow keys (`←` / `→`) now sort items cleanly without dragging the cursor across the screen.
- **[Tower Stack](https://fadongkwon.com/play/tower-stack/):** Spacebar and Enter drop blocks with crisp timing.
- **[Sudoku](https://fadongkwon.com/play/sudoku/):** Arrow keys move between cells while number keys (`1`–`9`) and Backspace/Delete enter or clear digits directly—making desktop play feel genuinely fast.

## 2. Eliminating nested scrolling in Marble Race

In [Marble Race](https://fadongkwon.com/play/marble-race/), large participant lists produce a tall ranking table. On desktop browsers, having an inner scrollable box inside an already scrollable page caused awkward scroll-wheel traps.

- I removed the nested scroll container on the results screen so the ranking flows cleanly.
- I also styled desktop scrollbars to be slimmer and less intrusive so they don't eat into the mobile-proportioned canvas.

> Because one shared web codebase feeds Android, Toss, and the browser, small desktop polish passes go a long way toward keeping web visitors playing longer.
{: .prompt-info }
