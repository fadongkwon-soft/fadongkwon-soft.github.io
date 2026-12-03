---
title: "Debugging a Jekyll Build Failure (Missing Tags & UTF-8 BOM) and Expanding Nightly Automations"
description: "Fixing a GitHub Actions Build and Deploy failure caused by missing English tag pages and UTF-8 BOM headers, plus an update on our nightly Threads, Toss review, GSC indexing, and new TikTok automation scripts."
date: 2026-12-04 01:20:00 +0900
categories: [Devlog, Engineering]
tags: [jekyll, github pages, automation, debugging, workflow, solo developer, dev log]
pin: false
image:
  path: /assets/img/20261204_jekyll-bom-fix-and-automation-update/cover.png
  alt: Summary cover for Jekyll UTF-8 BOM debugging and nightly automation expansion
permalink: /posts/jekyll-bom-fix-and-automation-update/
alt_url: /ko/posts/jekyll-bom-fix-and-automation-update/
---

As both the blog and operational automations grow, tiny encoding or structural slip-ups can halt the deployment pipeline. Here is a quick follow-up to [Three Agents Working Every Night](/posts/midnight-automation-agents/) covering a Jekyll CI failure and recent automation updates.

## 1. Debugging a two-step GitHub Actions `Build and Deploy` failure

On the night of November 26, right after pushing three new app posts (`16ddfdd`), GitHub Actions alerted me to a failed `Build and Deploy` run. Tracking it down revealed two back-to-back issues:

| Run ID | Commit | Result | Cause & Fix |
|---|---|---|---|
| `45818751553` | `16ddfdd` | **failure** | 7 new English tags used in the posts lacked `tags/<slug>/index.md` pages |
| `45819335254` | `7d1375f` | cancelled | Added the 7 English tag pages |
| `45819381808` | `40ce233` | **success** | **Stripped UTF-8 BOM** from the 7 tag files → build and deploy passed |

On Windows, creating markdown files with a **UTF-8 BOM** prevents Jekyll from recognizing the opening `---` front matter delimiter, breaking metadata or failing `htmlproofer` checks. It was a timely reminder of why [i18n_structcheck.py](file:///d:/Workspace/Github/fadongkwon-soft.github.io/tools/i18n_structcheck.py) checks front matter and BOMs.

## 2. Nightly automation status and adding TikTok scripts

The three scheduled nightly agents continue running unattended into December:

- **`daily-threads-posts`:** Picks 5 unposted high-revenue apps daily and posts them with video/images to Threads (`@fadongkwon.soft`) via `threads_picker.py` and `threads_post.py`.
- **`daily-toss-reviews`:** Collects ratings and reviews across all Apps in Toss mini-apps and updates the `revenue-ledger` dashboard.
- **`gsc-daily-index-requests`:** Submits queued unindexed `fadongkwon.com` URLs to Google Search Console up to the daily quota.

On top of that, on December 2 I added **`tiktok_picker.py`** and **`tiktok_post.py`** to `D:\Workspace\antigravity-automations` to extend the same automated publishing pattern to short-form video.

> When maintaining a Jekyll site on Windows, always save files as **UTF-8 without BOM** and create matching `tags/<slug>/index.md` pages whenever introducing a new English tag.
{: .prompt-info }
