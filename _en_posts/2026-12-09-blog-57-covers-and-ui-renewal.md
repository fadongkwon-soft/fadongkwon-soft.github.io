---
title: "Renewing 57 Blog Covers and Redesigning Our Sidebar and Awards Panel"
description: "Replacing 57 legacy post covers with topic-specific illustrations, moving pinned award announcements into a dedicated always-visible Awards panel, and reorganizing sidebar utility and social icons."
date: 2026-12-09 11:00:00 +0900
categories: [Devlog, Engineering]
pin: false
image:
  path: /assets/img/20261209_blog-57-covers-and-ui-renewal/cover.jpg
  alt: Summary cover for 57 blog cover renewals and sidebar UI redesign
permalink: /posts/blog-57-covers-and-ui-renewal/
alt_url: /ko/posts/blog-57-covers-and-ui-renewal/
tags: [ui, jekyll, github-pages, solo-developer, devlog]
---

As the devlog grew, two visual rough edges stood out on the homepage: dozens of older posts shared overly similar cover thumbnails, and pinning two award announcements at the top pushed fresh engineering posts down the feed. I took a focused pass to clean up both.

## 1. Renewing 57 blog covers with topic-specific art

![Gallery of renewed topic-specific blog post cover illustrations](/assets/img/20261209_blog-57-covers-and-ui-renewal/cover-gallery.jpg)
_Examples of renewed topic-specific illustrations across the blog_

I audited 57 existing posts and replaced their covers with distinct illustrations tailored to each article's topic—game physics, platform policy, automation pipelines, and retrospectives. You can browse the refreshed layout live on the [homepage feed](https://fadongkwon.com/).

- Scanning the home feed or archive pages now gives instant visual variety.
- Social link previews (Open Graph cards) also look sharper when shared across X, Threads, and messaging apps.

## 2. Unpinning award posts and adding an always-visible Awards panel

Awards build immediate trust with new visitors, but keeping two posts permanently pinned made the homepage feel static even when new articles shipped.

- I unpinned both award posts so the latest devlogs always appear right at the top.
- In their place, I added a dedicated **Awards panel** styled to match the existing desktop right-rail widgets—plus a compact mobile-only block—so recognition stays visible without hijacking the feed.

## 3. Two-row sidebar icons and dark-mode toggle alignment

Adding Threads, X, and TikTok to the sidebar footer crowded the single icon row.

- I split the footer into two balanced rows: **Utility** on top and **SNS** links below.
- I also matched the dark-mode toggle button's size, color, and vertical alignment with the surrounding icon buttons so the entire footer sits cleanly on one visual grid.

> Polishing first impressions matters just as much as shipping new features. The homepage now highlights fresh writing while keeping awards and social channels neatly organized.
{: .prompt-info }
