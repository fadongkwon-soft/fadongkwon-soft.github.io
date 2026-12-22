---
title: "Splitting 130 Static Web-Play Game Bundles Out of My Blog Repository"
description: "Why I moved over 130 instant web-play bundles into a dedicated GitHub Pages repository, and how I fixed the missing Play buttons across 131 game and app cards right after the migration."
date: 2026-12-22 00:07:00 +0900
categories: [Devlog, Engineering]
pin: false
image:
  path: /assets/img/20261222_web-play-repo-split-130-apps/cover.jpg
  alt: Modern editorial illustration of a sleek glass bridge connecting a sunlit library building to a vibrant arcade pavilion filled with colorful game tiles
permalink: /posts/web-play-repo-split-130-apps/
alt_url: /ko/posts/web-play-repo-split-130-apps/
tags: [web-play, github-pages, jekyll, solo-developer, dev-log]
---

As I kept adding instant browser versions of my apps under `/play/`, the site quietly grew to **more than 130 static game and utility bundles**. The catch was that every single compiled bundle lived inside the main Jekyll blog repository.

Even a one-line typo fix in a blog post had to lug 130 app bundles through builds and repository history, making deployments slower and heavier every week. I finally decided to **split the static web-play bundles into a dedicated repository**.

## What changed after separating the two repos

Using GitHub Pages subpath hosting, every existing URL (`fadongkwon.com/play/<id>/`) stayed completely identical while the underlying files moved to their own repo.

- **Faster blog builds**: Keeping only posts, covers, and catalog pages in the blog repo dramatically sped up Jekyll builds and link checks.
- **Independent app deploys**: Updating a game and redeploying its web build no longer touches the blog repository at all.
- **Zero broken links**: Every shared URL and in-post play button continued working without redirects.

## The unexpected gotcha — vanishing "Play" buttons

Right after migrating the 130 bundles out, I noticed a surprise: the **▶ Play** buttons on the [Games](/games/) and [Apps](/apps/) catalog cards had vanished across the board.

The reason was obvious in hindsight. The site's catalog builder checked whether a local `play/<id>/` directory existed inside the blog repository at build time. Once those folders moved to another repo, Jekyll assumed none of the apps had a web version.

### The fix: automatic deployed-ID syncing

Rather than maintaining a manual list, I wired the deployment flow to keep both repos in sync automatically:

1. Whenever the web-play deployment pipeline publishes a bundle to the play repo, it updates a lightweight JSON list of deployed IDs in the blog repo.
2. The catalog builder reads that synced ID list alongside the web-play index to render every card's play button.
3. All **131 deployed web-play apps**—including 8 certification quiz apps and Tarot Ping—now display their instant-play buttons reliably.

## Explore the updated catalog

With the split complete, the blog builds cleanly again and every instant-play link is live:

- **[Play Games in Browser](/games/)**
- **[Browse Utility & Lifestyle Apps](/apps/)**
- **[Full Web Play Catalog](/play/)**
