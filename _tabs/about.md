---
title: About
description: >-
  Solo developer behind Fadongkwon Soft — building 100+ games and learning apps, instant
  browser web play, Kurodeme Shorts, and sharing real solo-dev logs.
icon: fas fa-info-circle
order: 1
lang: en
locale: en_US
permalink: /about/
alt_url: /ko/about/
---

{% assign live_en = site.en_posts | where_exp: 'p', 'p.date <= site.time' %}
{% assign shorts_cnt = live_en | where_exp: 'p', 'p.categories contains "Kurodeme Shorts" and p.youtube_id' | size %}
{::nomarkdown}
<style>
.about-stats { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 0.75rem; margin: 0.5rem 0 1.75rem; }
@media (max-width: 640px) { .about-stats { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
.about-stat { display: flex; flex-direction: column; gap: 0.2rem; padding: 0.9rem 1rem; border-radius: 12px; border: 1px solid var(--main-border-color, rgba(128,128,128,.25)); background: var(--card-bg, transparent); text-decoration: none !important; transition: transform .15s ease, border-color .15s ease; }
.about-stat:hover { transform: translateY(-2px); border-color: var(--link-color, #2563eb); }
.about-stat-num { font-size: 1.35rem; font-weight: 800; line-height: 1.2; color: var(--heading-color, inherit); }
.about-stat-label { font-size: 0.82rem; font-weight: 600; color: var(--link-color, #2563eb); }
.about-stat-sub { font-size: 0.76rem; color: var(--text-muted-color, #6c757d); }
</style>
<div class="about-stats">
  <a class="about-stat" href="/games/">
    <span class="about-stat-num">{{ site.data.apps_games | size }}</span>
    <span class="about-stat-label">GAMES</span>
    <span class="about-stat-sub">Board · Puzzle · Arcade · Sports</span>
  </a>
  <a class="about-stat" href="/apps/">
    <span class="about-stat-num">{{ site.data.apps_others | size }}</span>
    <span class="about-stat-label">APPS</span>
    <span class="about-stat-sub">Kids · Exams · Tarot · Daily</span>
  </a>
  <a class="about-stat" href="/play/">
    <span class="about-stat-num">{{ site.data.web_play_ids | size }}</span>
    <span class="about-stat-label">WEB PLAY</span>
    <span class="about-stat-sub">Instant play in browser</span>
  </a>
  <a class="about-stat" href="/shorts/">
    <span class="about-stat-num">{{ shorts_cnt }} eps</span>
    <span class="about-stat-label">SHORTS</span>
    <span class="about-stat-sub">Kurodeme 3D Shorts</span>
  </a>
</div>
{:/nomarkdown}

## Who runs this

![Fadongkwon Soft](/assets/img/about/Logo_w_text_3.png){: width="320" .normal}

Hello. I'm the solo developer behind **Fadongkwon Soft**.

I'm a Data Scientist by day, and I'm a father of two. Since late 2024 I've been building and shipping apps by myself, using evenings after work and weekends. Planning, development, design, store submissions, web play, short-form videos, and this blog — all of it is mine.

There was nothing dramatic behind starting. Watching the costs of raising children climb, I wanted to build something that would accumulate value over time instead of just spending hours. What started with a single learning app for my kids has grown into {{ site.data.apps_count }}+ games and apps across mobile and the web, plus a 3D animated shorts series starring my desk goldfish — and I document everything I learn along the way here.

## Where the name comes from

- My children's given name is **Ryu**.
- As a kid I played the Street Fighter arcade game a lot, and it has a character named **Ryu**.
- Ryu's signature move — throwing an energy wave — is 'Hadouken' in Japanese, but in Korea it was known as **Padongkwon**.
- I'm their father, so I could have left the 'Pa' alone, but I changed it to **F** to carry **Fa**mily as well.
- And that is how **Fadongkwon** came about.

## Logo

The **F** in Fadongkwon was drawn by overlaying the joystick motion you use to perform that move in the game with the shape of the energy wave itself.

![Street Fighter joystick motion and the Fadongkwon logo](/assets/img/about/streetfighter.png){: width="350" .normal}

## What's here

This site is both the **home for every Fadongkwon Soft game and app** and a **working notebook** of what it takes to run them solo. Four things, mainly.

**1. Game & app catalog + instant browser play**
Board, puzzle, arcade, brain, sports, card, and siege mini games alongside kids' learning apps (Hangul, Math, and English Monsters), certification exam banks, health and weekend utilities, fortune content, and party apps — **{{ site.data.apps_count }} apps and games** in total. **[Games](/games/)** and **[Apps](/apps/)** stay up to date automatically from the shared app registry, and **{{ site.data.web_play_ids | size }} titles** can be played right in your browser with no install on **[PLAY](/play/)**.

**2. Solo development & operations logs**
Starting from the early lessons in [What I learned shipping 8 apps as a solo developer with a day job](/posts/solo-dev-8-apps/), the blog now covers what it actually looks like to build and maintain 100+ apps alone: store reviews, consolidating into themed Toss hub apps ([Hub conversion log](/posts/toss-hub-conversion/)), shared build and release automation, web play deployment, monetization, and platform policy battles. The thinner the existing material on a topic, the more detail and real numbers I try to share. Browse everything in the **[dev log](/archives/)** or by **[category](/categories/)**.

**3. Kurodeme Shorts**
A short-form 3D animated series starring the four juvenile Black Moor goldfish living in the tank beside my desk — **Inky, Flip, Mochi, and Bubbles** — peeking at the apps and games I build and offering unsolicited commentary. Published in both Korean and English, every episode on **[SHORTS](/shorts/)** links straight to the featured game so you can play it right away.

**4. Learning & exam notes + Tarot card dictionary**
Practical notes gathered while helping my kids with Korean literacy, math, and English, plus guides on certification exams. There is also the **[Tarot Card Meaning Dictionary](/tarot/)**: all **78 cards** from my tarot apps (Tarot Fortune, Tarot Ping), with original artwork and interpretations written from scratch based on traditional Rider–Waite imagery.

## Where to play

Fadongkwon Soft games and apps are available across three platforms:

- **Web browser ([PLAY](/play/))**: Instant play on phone, tablet, or desktop with no download (**{{ site.data.web_play_ids | size }} titles**).
- **Google Play**: Both standalone apps and themed hub apps (**{{ site.data.apps_play_count }} live**).
- **Apps in Toss (Toss mini apps)**: Centered around themed **Fadongkwon Hub** apps covering board games, puzzles, arcade, brain training, sports, kids' learning, fortune, trivia, party, health, weekend, and certifications (**{{ site.data.apps_toss_count }} live**, plus titles bundled inside hubs).

> Games are on **[Games](/games/)**, everything else is on **[Apps](/apps/)**, and instant browser versions live on **[PLAY](/play/)**. Kids' learning apps such as the Monsters series are completely ad-free.
{: .prompt-tip }

## Channels & contact

Bug reports, feature suggestions, and collaboration enquiries go to **[admin@fadongkwon.com](mailto:admin@fadongkwon.com)**. For bugs, telling me which device and what you were doing gets it fixed far faster.

New releases and Kurodeme Shorts are also posted on the official channels below, though **email is always the most reliable way to reach me** — social DMs can sit unseen for a while.

- **YouTube**: [English (@fadongkwon-en)](https://www.youtube.com/channel/UCgKyTAQjqKJ7zw9NLmTxwVQ) · [Korean (@fadongkwon-soft)](https://www.youtube.com/channel/UCu2LIBb6Tmhh6_7Q4xoMqnA)
- **Instagram**: [@fadongkwon.en](https://www.instagram.com/fadongkwon.en/) (EN) · [@fadongkwon.soft](https://www.instagram.com/fadongkwon.soft/) (KR)
- **Threads / X / TikTok**: [X (EN)](https://x.com/fadongkwon_en) · [X (KR)](https://x.com/FadongkwonSoft) · [Threads](https://www.threads.com/@fadongkwon.soft) · [TikTok](https://www.tiktok.com/@fadongkwon.com)

How personal data is handled is documented in the [privacy policy](/privacy/). This blog and the web play hub run without web ads; operating costs are supported by in-app ads in select mobile apps (excluding ad-free kids' learning apps).
