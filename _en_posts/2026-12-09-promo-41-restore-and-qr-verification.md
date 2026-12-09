---
title: "Restoring 41 Micro-Promotions with an Automated Mobile QR Verification Page"
description: "How I eliminated the manual phone-testing bottleneck while restoring 41 Toss mini-app micro-promotions by generating a single scannable QR verification grid."
date: 2026-12-09 18:00:00 +0900
categories: [Devlog, Platform]
pin: false
image:
  path: /assets/img/20261209_promo-41-restore-and-qr-verification/cover.jpg
  alt: Summary cover for restoring 41 micro-promotions with QR verification grid
permalink: /posts/promo-41-restore-and-qr-verification/
alt_url: /ko/posts/promo-41-restore-and-qr-verification/
tags: [apps-in-toss, toss, promotion, automation, solo-developer, devlog]
---

Restoring a single promotion in the Apps-in-Toss console is trivial: copy the test deep link, send it to your phone, and tap it. Restoring **41 micro-promotions at once** and verifying every single one on a real device is a completely different story.

## 1. The real-device QA bottleneck

Re-enabling promotion configs in the console isn't enough—each mini-app needs a quick physical check inside the Toss app to confirm the deep link opens cleanly and triggers the reward flow as expected.

- Manually copying and messaging 41 test links back and forth is slow and error-prone.
- It is also easy to lose track of which apps passed and which ones still need a re-check, especially when separate test links (like our updated Face Fortune promotion) are mixed in.

## 2. Turning 41 test links into one scannable QR grid

To remove the friction, I generated a single local **QR verification page** displaying all 41 restored promotion test links in a clean card grid.

- With the page open on my monitor, I simply scanned down the grid with my phone camera—launch, verify trigger, move to the next card—without touching copy-paste once.
- Any broken link or mismatched screen stood out immediately, cutting the full 41-app QA pass by more than half.

> Once a portfolio grows past a few dozen apps, QA ergonomics matter just as much as build automation. A five-minute QR test sheet turns a tedious evening of manual checks into a smooth sweep.
{: .prompt-info }
