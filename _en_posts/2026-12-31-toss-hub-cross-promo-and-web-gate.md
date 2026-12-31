---
title: "From App to App: Designing Hub Cross-Promo Banners and Web Demo Gates"
description: "How I added lightweight result-screen cross-promotion banners to circulate traffic across hub apps and unified the rewarded demo gate across five web utility apps."
date: 2026-12-31 15:00:00 +0900
categories: [Devlog, Platform]
pin: false
image:
  path: /assets/img/20261231_toss-hub-cross-promo-and-web-gate/cover.jpg
  alt: Playful 16:9 isometric geometric illustration of floating pastel app-card islands connected by glowing curved bridges and gliding paper airplanes in sky blue, lavender, and peach
permalink: /posts/toss-hub-cross-promo-and-web-gate/
alt_url: /ko/posts/toss-hub-cross-promo-and-web-gate/
tags: [cross-promotion, hub-app, toss-miniapp, web-play, traffic-loop, platform]
---

Standalone mini-apps tend to behave like isolated islands: a player finishes one round and immediately closes the app. Once apps are grouped into themed hubs, however, you gain a much better opportunity—suggesting **the next app that matches what the player just enjoyed** right at the natural pause.

In late December, I wrapped up two connected improvements to strengthen that loop: (1) a lightweight **result-screen cross-promotion banner** shared across apps, and (2) a consistent **web-demo gate** across five utility apps.

## Result-Screen Cross-Promo Banner: Catching the Natural Pause

Previously, links to sibling apps lived mostly at the bottom of the home screen or tucked inside a menu, so players rarely noticed them right after finishing a session. I added a dedicated, compact cross-promo banner to the shared promotion module that mounts directly on the result screen.

- **Timed to screen transitions:** Whenever a game or test switches to its result screen, the banner refreshes cleanly—right when the user is deciding what to do next.
- **Platform-aware routing:** Inside Toss mini-apps it routes directly to sibling mini-apps and hubs; on Google Play and the web it opens the matching store or web-play destination.
- **Self-exclusion & relevance:** The current app is filtered out automatically, prioritizing related titles so recommendations feel genuinely useful rather than random noise.

For example, right after checking your score in [Reaction Challenge](https://fadongkwon.com/play/reaction/), you can jump straight into another quick reflex game or hub tool with a single tap.

## Unifying the Web Demo Gate Across 5 Utility Apps

The site's [Web Play](/play/) section serves as an instant, zero-install showcase. However, five utility apps—Festival Calendar, Food Calorie, Forest Map, Stretch Routine, and Travel Season—had slightly inconsistent demo-gate behavior compared to the rest of the catalog.

I aligned all five to a single, predictable rule:

- **Immediate first value:** Core browsing and initial checks remain open so visitors can experience the tool right away, with a uniform demo gate only on deeper lookups.
- **Cleaner handoff to native apps:** Visitors who enjoy the web preview have a clear path to install the standalone Google Play app or open the corresponding hub.

## Takeaway

Building new apps is only half the equation; creating **smooth pathways between the apps you already have** is what turns one-off visits into returning sessions across the whole portfolio.

- [Browse all Web Play apps](/play/)
- [Explore the full app catalog](/apps/)
