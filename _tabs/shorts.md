---
title: Kurodeme Shorts
description: >-
  Short-form animated episodes featuring four juvenile Black Moor goldfish
  peeking at the web games and apps their human builds every day.
icon: fas fa-fish
order: 3
lang: en
locale: en_US
permalink: /shorts/
alt_url: /ko/shorts/
---

Four little Black Moor telescope-eye goldfish I raise next to my desk kept pressing their noses against the aquarium glass every time I built a new app—so I turned them into a short-form series.

## Meet the Four Goldfish

![Four Black Moor goldfish characters: Inky, Flip, Mochi, and Bubbles](/assets/img/kurodeme/characters.jpg)

| Character | MBTI | Signature Look | Personality |
| :--- | :---: | :--- | :--- |
| **Inky** | `INTJ` | Tiny round gold glasses | Serious analyst who always gives commentary |
| **Flip** | `ESTP` | Red sports headband | Impatient challenger who brags too early |
| **Mochi** | `ISFP` | Chubby belly & green leaf hat | Laid-back foodie who only cares about pellets |
| **Bubbles** | `INFP` | Smallest fish & yellow star clip | Dreamy baby goldfish blowing tiny bubbles |

## Watch & Play

- **Play all web games & apps:** [fadongkwon.com/play/](https://fadongkwon.com/play/)
- **YouTube (EN):** [Kurodeme Shorts EN](https://www.youtube.com/channel/UCgKyTAQjqKJ7zw9NLmTxwVQ)
- **Instagram (EN):** [@fadongkwon.en](https://www.instagram.com/fadongkwon.en/)
- **X (EN):** [@fadongkwon_en](https://x.com/fadongkwon_en)

## Watch Episodes

<style>
.shorts-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 1.5rem; margin: 1.25rem 0 2rem; }
.shorts-card { border: 1px solid var(--main-border-color, rgba(128,128,128,.25)); border-radius: 14px; overflow: hidden; background: var(--card-bg, transparent); display: flex; flex-direction: column; }
.shorts-player { position: relative; width: 100%; aspect-ratio: 9 / 16; background: #0b1220; }
.shorts-player iframe { position: absolute; inset: 0; width: 100%; height: 100%; border: 0; }
.shorts-body { padding: 0.9rem 1rem 1rem; display: flex; flex-direction: column; gap: 0.45rem; flex: 1; }
.shorts-date { font-size: 0.78rem; opacity: 0.7; }
.shorts-title { font-weight: 700; font-size: 0.98rem; line-height: 1.4; margin: 0; }
.shorts-desc { font-size: 0.85rem; opacity: 0.85; line-height: 1.45; margin: 0; flex: 1; }
.shorts-actions { display: flex; gap: 0.5rem; flex-wrap: wrap; margin-top: 0.5rem; }
.shorts-btn { display: inline-block; font-size: 0.82rem; font-weight: 600; padding: 0.35rem 0.75rem; border-radius: 8px; text-decoration: none !important; border: 1px solid var(--main-border-color, rgba(128,128,128,.35)); }
.shorts-btn.primary { background: #2563eb; color: #fff !important; border-color: #2563eb; }
</style>

{% assign live_en = site.en_posts | where_exp: 'p', 'p.date <= site.time' %}
{% assign shorts_posts = live_en | where_exp: 'p', 'p.categories contains "Kurodeme Shorts" and p.youtube_id' | sort: 'date' | reverse %}
{% if shorts_posts.size > 0 %}
<div class="shorts-grid">
{% for p in shorts_posts %}
  <article class="shorts-card">
    {% if p.youtube_id %}
    <div class="shorts-player">
      <iframe src="https://www.youtube.com/embed/{{ p.youtube_id }}" title="{{ p.title | escape }}" loading="lazy" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>
    </div>
    {% endif %}
    <div class="shorts-body">
      <div class="shorts-date">{{ p.date | date: "%Y-%m-%d" }}</div>
      <h3 class="shorts-title"><a href="{{ p.url }}">{{ p.title }}</a></h3>
      <p class="shorts-desc">{{ p.description }}</p>
      <div class="shorts-actions">
        {% if p.play_url %}<a class="shorts-btn primary" href="{{ p.play_url }}" target="_blank" rel="noopener">Play Now</a>{% endif %}
        <a class="shorts-btn" href="{{ p.url }}">Read Post</a>
      </div>
    </div>
  </article>
{% endfor %}
</div>
{% else %}
New episodes are coming soon.
{% endif %}
