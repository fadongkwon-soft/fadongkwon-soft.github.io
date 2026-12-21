---
title: "Quick Go Growth Program Results — 21,310 New Visitors, and 70 (0.33%) Returned the Week After"
description: "Over eleven days starting November 30, more than 21,000 new users arrived in Quick Go through the Apps in Toss growth program. After the full post-promotion week (Dec 14–20) closed, 70 users (0.33%) returned—landing between Gomoku (1.00%) and Tap Bird (0.14%) while doubling daily active users and multiplying weekly returning players by 3.7x. Here is what age targeting fixed, how gender demographics inverted, and why a 77% first-move rate still lost players before the puzzle screen."
image:
  path: /assets/img/20261221_toss-growth-program-mini-go-result/cover.jpg
  alt: Sunlit wooden desk with a 9x9 Go board, black and white stones, and a warm cup of green tea
date: 2026-12-21 20:30:00 +0900
pin: false
categories: [Devlog, Platform]
permalink: /posts/toss-growth-program-mini-go-result/
alt_url: /ko/posts/toss-growth-program-mini-go-result/
tags: [apps in toss, toss, mini app, solo developer, dev log]
---

At the end of November, I wrote about [Quick Go being selected for the Apps in Toss Growth Program](/posts/toss-growth-program-mini-go/). Applying everything learned from [the Gomoku and Tap Bird results](/posts/toss-growth-program-d7-result/), I shipped a full pre-launch rebuild before November 30: an instant-play 9×9 first screen, 365 unique-solution Daily Go Puzzles, a Hard win-streak leaderboard, local kyu/dan ranks, and working event tracking.

The promotion ran from November 30 through December 10 until the budget ran out. Now that the first full week after the promotion (`Dec 14–20`) has closed, I pulled the final numbers from the Apps in Toss console on December 21.

## The headline — all three apps side by side

Using the exact same definition as the previous post (weekly new cohorts during the promotion who returned in the full week after it ended):

| Metric | Gomoku | Quick Go | Tap Bird |
| --- | --- | --- | --- |
| Promotion window | Oct 26 – Nov 5 (10 days) | Nov 30 – Dec 10 (11 days) | Oct 26 – Nov 6 (11 days) |
| New users (weekly cohorts) | 21,676 | **21,310** | 21,471 |
| Returned the week after | **215 (1.00%)** | **70 (0.33%)** | **30 (0.14%)** |
| Daily active users (before → after) | 101 → 161–170 | **20 → 37–44** | 32 → 16–25 |
| 1-star reviews during promo | Several (before win-only fix) | **0** (4.1 avg) | Several |

For Quick Go, the November 30 weekly cohort (14,420 new) brought back **38 users (0.26%)** in Week 2 (`Dec 14–20`), and the December 7 cohort (6,890 new) brought back **32 users (0.46%)** in Week 1 (`Dec 14–20`)—**70 returning players (0.33%)** in total.

That is one-third of Gomoku's rate (1.00%) and 2.4 times Tap Bird's (0.14%). Because Quick Go started from a much smaller baseline, those 70 players visibly lifted the app's floor.

## 2× daily active users, 3.7× weekly returning players

| Period | Daily active users (avg) | Avg session | Ad impressions / DAU |
| --- | --- | --- | --- |
| Before promo (Nov 12–26) | 13–27 (~20) | 241s (4m 01s) | 2.80 (prior 4 days) |
| During promo (Nov 30–Dec 10) | 1,790–2,168 | 53s | 1.12 |
| Right after (Dec 11–13) | 44–52 (47.7) | 398s (6m 38s) | 4.99 |
| Full week after (Dec 14–20) | 30–42 (**37.1**) | **355s (5m 55s)** | **3.79** |

Looking at weekly active users makes the shift even clearer:

- In the two weeks before the promotion (`Nov 16` and `Nov 23` weeks), weekly returning users sat flat at **23 and 23**.
- In the full week after (`Dec 14–20`), weekly active users reached 160 (75 new + **85 returning**), with 70 of those 85 coming directly from the promotion cohorts.
- Across the ten post-promotion days (`Dec 11–20`), average session length jumped to **368 seconds (6 minutes 8 seconds)**—1.5× longer than before—and daily ad impressions and revenue settled at **more than 3×** the pre-promotion baseline.

The 70 people who stayed are not drive-by browsers; they sit down and play multiple full games.

## "New users only" targeting eliminated the reward bubble

In the Gomoku and Tap Bird post, the sharpest signal was the D+7 cliff: while the promotion was still running, D+7 looked like 1.2–1.8%, then collapsed to 0.03–0.3% the day it ended because people were coming back for another 5-won reward.

For Quick Go, I set the console audience to **new users only, age 40+**. The cliff disappeared completely:

| New cohort dates | When D+7 landed | Quick Go D+7 |
| --- | --- | --- |
| Nov 30 – Dec 2 | Still during promotion | 5 / 5,955 = **0.084%** |
| Dec 4 – Dec 9 | After promotion ended | 11 / 12,657 = **0.087%** |

In-promo and post-promo D+7 were virtually identical. Even better, D+14 for the Nov 30 – Dec 2 cohorts held at `4 / 5,955 = 0.067%`—almost everyone who survived to Day 7 was still playing at Day 14.

## Age matched perfectly; gender flipped completely

Age targeting worked as advertised: **99.4%** of promotion visitors were 40 or older (40s: 11.3%, 50s: 35.4%, 60+: 52.7%).

What surprised me was the gender split:

| Period | Male | Female | Age 50+ |
| --- | --- | --- | --- |
| Before promo (Nov 12–26) | **67%** | 33% | 47% |
| During promo (Nov 30–Dec 8) | 37.4% | **62.6%** | 88.1% |
| After promo (Dec 11–20) | **65.5%** | 34.5% | 62.5% |

Over 60% of 40+ visitors on Toss's Benefits tab are women, whereas two-thirds of Quick Go's organic players are men. The very day after the promotion ended, the audience snapped right back to 65.5% male. Matching the age bracket helped, but the underlying gender skew of Benefits-tab traffic still created a gap between Gomoku (1.00%) and Go (0.33%).

## 77% placed a first stone, yet almost no one reached the Daily Puzzle

Because console event logs expire after 14 days, I backed up the full funnel on December 8 while the campaign was still live:

| Funnel step | 14-day total | Share of campaign entries |
| --- | --- | --- |
| Campaign landing screen | 18,587 | 100.0% |
| Placed first stone | 14,300 | **76.9%** |
| Captured stones | 4,448 | 23.9% |
| Finished a game | 3,562 | 19.2% |
| Cleared Daily Go Puzzle | 104 | 0.6% |
| Tapped tomorrow's reminder | 9 | 0.05% |

Two takeaways jump off the table:

1. **The instant-play first screen worked.** More than **three in four visitors (76.9%)** who came in for a 10-second point reward actually placed a stone on the 9×9 board.
2. **Go takes too long to finish for a result-screen hook.** A game of Gomoku wraps up in under a minute, so players naturally reach the end screen and discover the Daily Puzzle and reminder button. Even on a 9×9 Go board, finishing a game takes dozens of moves, and 75% of players who placed a first stone left before the game ended—meaning almost no one ever saw the 365 Daily Go Puzzles or the reminder button tucked behind the result screen.

On the bright side, the rule to [only ask for a rating after a win](/posts/review-prompt-after-win/) held up under 21,000+ visitors: **zero 1-star reviews**, with three 5-star, one 4-star, and one 3-star review.

## Takeaways after three growth programs

Across Gomoku, Tap Bird, and Quick Go—roughly **64,000** Benefits-tab visitors in total—a clear pattern has emerged:

1. **Audience-genre fit decides most of the outcome.** Zero-explanation board game (Gomoku, 1.00%) > classic board game with steeper rules and gender skew (Quick Go, 0.33%) > reflex arcade mismatched with an older audience (Tap Bird, 0.14%).
2. **Turn on "new users only" targeting whenever available.** Removing repeat reward claims makes week-one retention readable immediately.
3. **For longer games, do not hide short retention hooks behind the match-end screen.** If another slow-paced game gets selected next time, I will surface a 30-second daily challenge much earlier instead of waiting for a full game to finish.

You can also try [Quick Go directly in your browser](/play/mini-go/), including the 365 Daily Go Puzzles and local kyu/dan ranks shipped for this update.
