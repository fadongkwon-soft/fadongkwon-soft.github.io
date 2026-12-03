---
title: "Google Play Repeated Rejections and the Policy Center Snapshot Lag"
description: "Why Korea Forest Map - Stamps kept getting rejected over 'missing sources' despite valid HTTP 200 URLs, how simplifying the en-US listing resolved it, and why the Play Console Policy Center keeps showing old violations until re-review passes."
date: 2026-12-04 01:10:00 +0900
categories: [Devlog, Platform]
tags: [google play, app review, opendata, solo developer, dev log]
pin: false
image:
  path: /assets/img/20261204_play-rejection-and-policy-center-lag/cover.png
  alt: Summary cover for Google Play repeated rejections and Policy Center lag
permalink: /posts/play-rejection-and-policy-center-lag/
alt_url: /ko/posts/play-rejection-and-policy-center-lag/
---

In late November, `Korea Forest Map - Stamps` (`com.fadongkwon.forest_map`) was repeatedly rejected by Google Play review. Even though all five listed URLs returned HTTP `200`, the rejection notice kept claiming *"two or more sources appear to be used, not all sources listed"*—and even after submitting a fix, the Policy Center page still displayed the old violation.

## 1. Why valid URLs still triggered a rejection: `en-US` wording

The issue wasn't broken links; it was how the **`en-US` full description** in [play-listings.json](file:///d:/Workspace/apps-in-toss-games/store-assets/forest-map/play-listings.json) read to an English-speaking reviewer:

1. **Mentioning `local governments` twice:** Phrases like *"which compiles local government records..."* and *"186 records from South Korean local governments"* made reviewers assume the app pulled directly from multiple municipal governments without listing each municipality's URL.
2. **Plural header + extra agency links:** The app actually uses **one** standard dataset (`data.go.kr`, ID `15013111`), yet using a plural `Official Data Sources` header alongside 5 agency URLs (`mois.go.kr`, `english.forest.go.kr`) reinforced the impression of missing sources.
3. **Secondary wording:** Terms such as `managing agencies` and `each forest's official reservation channel` also sounded like external data feeds.

I stripped out the `local governments` background phrasing and stated plainly that the app uses **only the single standard dataset (`15013111`)** and no other government or third-party sources.

## 2. Committing via API in Rejected state and submitting in Console

When pushing the updated `en-US` and `ko-KR` listings via the Play Developer API (`06274339150401088534`), one quirk popped up:

- While an app is in **Rejected** status, Google Play blocks automatic review submission (`changesNotSentForReview=false`) over the API.
- I committed the listing edits with `--no-review` and then clicked **"Send changes for review"** (13 changes) directly under **Publishing overview** in Play Console.

## 3. Why the Policy Center still shows old violations after resubmitting

When opening the Policy Center link the next morning after submitting a fix, the original violation and old `en-US` text snapshot were still on screen. Checking closely confirmed this is standard Play Console UI behavior:

- As long as the `Update under review` banner is present, the Policy Center page **retains the initial rejection snapshot until the resubmitted update passes review**.

> For public-data apps, explaining how a national portal aggregates municipal records in your English store description can backfire. If your app relies on a single standard dataset, keep both the wording and URLs strictly focused on that single source.
{: .prompt-info }
