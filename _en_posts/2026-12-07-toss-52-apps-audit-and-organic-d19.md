---
title: "Auditing All 52 Toss Mini-Apps: Launch Status and Organic-500 D-19 Check"
description: "Running a workspace-wide audit across 52 Toss mini-apps to catch any approved-but-unreleased bundles and checking D-19 organic traffic progress ahead of the December 26 ad policy."
date: 2026-12-07 01:00:00 +0900
categories: [Devlog, Platform]
pin: false
image:
  path: /assets/img/20261207_toss-52-apps-audit-and-organic-d19/cover.jpg
  alt: Summary cover for 52 Toss mini-apps audit and D-19 organic traffic check
permalink: /posts/toss-52-apps-audit-and-organic-d19/
alt_url: /ko/posts/toss-52-apps-audit-and-organic-d19/
tags: [apps-in-toss, toss, in-app-ads, ad-policy, solo-developer, devlog]
---

Once a workspace grows to **52 live mini-apps**, it becomes dangerously easy to miss a small manual step in the console. After discovering one case where an approved bundle sat unpublished because the final "Release" button hadn't been clicked, I ran two workspace-wide audits across all 52 apps.

## 1. Checking all 52 apps for "approved but unreleased" bundles

Querying bundle statuses across every OPEN mini-app confirmed the portfolio is clean:

- **Result:** **0 apps** were left sitting in an `APPROVED` + `deployed: false` state. All 52 apps currently have their latest approved bundle live (`deployed: true`).
- **Takeaway:** With 50+ apps, assuming "review passed = live" is risky—automating a quick status sweep eliminates silent release gaps.

## 2. D-19 midpoint check on the 500-organic-visitor ad rule

Following up on [our December 4 policy breakdown](/posts/toss-organic-500-and-5won-promo/), I checked non-promotion referrer traffic across all 52 apps on **December 7**—19 days before the **December 26** enforcement date:

- **Current grace period:** Because enforcement hasn't triggered yet, all **49 ad-enabled apps** (excluding 3 ad-free kids apps) still show active ad impressions over the past 30 days.
- **10 apps safely past 500:** Ten titles already exceed 500 on both cumulative non-Benefits-tab DAU and a conservative unique-organic lower-bound estimate.
- **Reading the numbers carefully:** Daily DAU sums from the reporting API count repeat visits, whereas Toss's 500-user rule tracks **cumulative unique organic visitors** (including promo-acquired users who later return organically). Using the API numbers as a conservative baseline and cross-checking the console's In-App Ad tab keeps the rollout predictable.

> Managing 50+ mini-apps solo only scales when release checks and policy-deadline audits are scripted rather than remembered by hand.
{: .prompt-info }
