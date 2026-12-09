---
title: "Migrating Midnight Operations to Scheduled Sidecar Automations Managed as Code"
description: "Moving five daily midnight jobs—Toss review scraping, Google Search Console indexing, and Threads/X/TikTok posting—into Antigravity scheduled sidecar automations with declarative, version-controlled definitions."
date: 2026-12-09 19:00:00 +0900
categories: [Automation, Engineering]
pin: false
image:
  path: /assets/img/20261209_scheduled-sidecar-automations-migration/cover.png
  alt: Summary cover for migrating midnight operations to scheduled sidecar automations
permalink: /posts/scheduled-sidecar-automations-migration/
alt_url: /ko/posts/scheduled-sidecar-automations-migration/
tags: [automation, ai-agent, antigravity, workflow, solo-developer, devlog]
---

Once our overnight agent suite grew to five recurring jobs—Toss review collection, Google Search Console indexing, and automated promotion across Threads, X, and TikTok—editing schedules and prompts by hand inside a UI became brittle. I migrated the entire midnight routine to **Antigravity scheduled sidecar automations** managed declaratively from code.

## 1. Staggering schedules to avoid browser collisions

When multiple browser-driven agents hit the same debugging session at once, tab focus and clicks collide. Spacing each job five minutes apart after midnight keeps every run isolated:

| Time (KST) | Scheduled Job | Responsibility |
|---|---|---|
| `00:00` | **Threads Promotion** | Publish 5 top-earning unposted apps |
| `00:05` | **Toss Review Sync** | Collect new ratings/reviews and refresh the dashboard |
| `00:10` | **X Promotion** | Publish 2 video posts for unposted apps |
| `00:15` | **TikTok Promotion** | Upload 2 unposted app reels |
| `00:20` | **Google Indexing** | Request indexing up to the daily quota |

## 2. Least-privilege grants and reproducible installs

Each automation declares only the specific workspace folders, commands, and browser actions it needs.

- **Safe dry-run by default:** Running the installer previews what will change without touching live files; explicit write flags apply updates cleanly whenever a prompt or schedule changes.
- **Explicit opt-in activation:** Installing a sidecar definition never starts it silently—I still toggle each job on from the Automations dashboard once verified.
- **Portable setup:** Because every schedule, grant, and prompt lives in versioned text, migrating to a new machine or refining posting rules takes one command instead of clicking through five forms.

> As solo automation grows, reproducibility matters as much as the scripts themselves. Treating scheduled agents as code keeps our midnight pipeline transparent and easy to evolve.
{: .prompt-info }
