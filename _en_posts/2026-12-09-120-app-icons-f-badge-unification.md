---
title: "Unifying 120 App Icons Under a Single Standard F-Logo Badge"
description: "Applying a consistent navy rounded badge with a white F logo across all remaining 41 apps and 120 web icons—covering Google Play, Toss, Android launcher mipmaps, and our website."
date: 2026-12-09 13:00:00 +0900
categories: [Devlog, Engineering]
pin: false
image:
  path: /assets/img/20261209_120-app-icons-f-badge-unification/cover.jpg
  alt: Summary cover for unifying 120 app icons with standard F-logo badge
permalink: /posts/120-app-icons-f-badge-unification/
alt_url: /ko/posts/120-app-icons-f-badge-unification/
tags: [ui, automation, app-launch, solo-developer, devlog]
---

When you have ten apps, unique icon styles feel playful. When you display **120 apps side by side in a single card grid**, inconsistent styling starts to look noisy. To make every title immediately recognizable as part of the same indie studio, I unified every app icon with a **standard F-logo badge**.

## 1. One spec across four asset targets

Even a tiny drift in badge size or padding stands out in a grid, so I automated the badge overlay to enforce identical proportions everywhere:

- **Visual rule:** Preserve each app's original artwork while placing a crisp **navy rounded tile with a white F mark** at a fixed ratio and margin.
- **Four outputs in one pass:** Updating an app regenerates its Google Play store icon, Toss logo, Android launcher mipmaps (`mdpi` through `xxxhdpi`), and 128×128 website icon simultaneously.

## 2. Finishing the last 41 apps and syncing all 120 web icons

![Sample grid of app icons unified with the standard F-logo badge](/assets/img/20261209_120-app-icons-f-badge-unification/f-badge-grid.jpg)
_24 live app icons unified under the standard navy F-logo badge_

After finishing the remaining 41 unbadged titles—including party apps like Juice Spinner and Spin the Bottle—all **120 icons across [Web Play](/play/), [Games](https://fadongkwon.com/games/), and [Apps](https://fadongkwon.com/apps/)** now share one cohesive identity.

- Existing Play Store apps already have their updated launcher mipmaps staged in the Android project, so each app automatically picks up the new icon on its next release build.
- Every future release now includes the badge step in our launch checklist by default.

> Seeing 120 cards aligned under one subtle studio badge instantly elevates the whole catalog from a collection of experiments into a unified brand.
{: .prompt-info }
