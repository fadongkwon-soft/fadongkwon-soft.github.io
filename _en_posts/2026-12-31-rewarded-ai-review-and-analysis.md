---
title: "Value Over Interruption: Adding Rewarded AI Go Reviews & Reaction Analytics"
description: "Instead of forcing interstitial ads, I added opt-in rewarded reports that players actually want to open: an AI post-game review for Mini Go and a precision percentile & consistency report for Reaction Challenge."
date: 2026-12-31 15:30:00 +0900
categories: [Devlog, Game]
pin: false
image:
  path: /assets/img/20261231_rewarded-ai-review-and-analysis/cover.jpg
  alt: Modern 16:9 editorial illustration on cream paper of a sunlit cedar Go board transitioning through glowing cobalt and amber analytics arcs into a minimalist stopwatch pulse wave
permalink: /posts/rewarded-ai-review-and-analysis/
alt_url: /ko/posts/rewarded-ai-review-and-analysis/
tags: [rewarded-ads, game-ux, mini-go, ai-review, reaction-test, game-design]
---

The hardest part of monetizing casual games with ads is figuring out how **not to ruin the play loop**. Forced interstitials after every round might bump short-term impressions, but they quickly exhaust players and drive exits.

In my December 31 update, I leaned into the opposite approach: **give players an optional reward they genuinely want to see right after a round**. I rolled this out first on two flagship titles.

## 1. Mini Go — Post-Game AI Review Report

[Mini Go](https://fadongkwon.com/play/mini-go/) is a brisk 9×9 Go match, and the moment a game finishes, almost every player wonders the same thing: *"Where did the game turn?"* or *"Which move sealed the win?"*

To answer that curiosity, I added an opt-in **AI Game Review** button on the result screen:

- **Voluntary value exchange:** Watching a short rewarded ad unlocks an AI-generated breakdown of the match flow and turning points.
- **Stronger replay loop:** Instead of seeing a bare win/loss score and leaving, players walk away with actionable takeaways they want to test in the next match.
- **Graceful cancellation:** If a player dismisses the ad early, the button simply re-enables without breaking the screen state.

## 2. Reaction Challenge — Precision Reaction Report

In [Reaction Challenge](https://fadongkwon.com/play/reaction/), your average reaction time in milliseconds is fun on its own—but competitive players immediately want to know how they stack up and how consistent their rounds were.

I added a rewarded **Detailed Reaction Report** card on the result screen:

- **Estimated Top Percentile:** Translates your average reaction speed into an intuitive top-% bracket.
- **Best, Worst & Standard Deviation:** Calculates your fastest tap, slowest tap, and round-to-round spread so you can tell whether a high score was a lucky spike or rock-solid consistency.
- **Platform-aware availability:** The button only appears when a rewarded placement is actually available (Google Play and supported mini-app environments), avoiding dead buttons on unsupported platforms.

## Three Rules for Respectful Rewarded UX

Building these two features reinforced three simple guardrails:

1. **Never gate the core result.** Players always see their score and win/loss outcome immediately.
2. **Reward curiosity, not frustration.** Offer deeper insights right at the peak moment of post-game curiosity.
3. **Render the result first.** Never block the result screen waiting for an ad SDK response so the app never feels frozen.

Next, I plan to bring similar opt-in analysis reports to more puzzle, board, and test apps across the lineup.

- [Play Mini Go in your browser](https://fadongkwon.com/play/mini-go/)
- [Try Reaction Challenge in your browser](https://fadongkwon.com/play/reaction/)
