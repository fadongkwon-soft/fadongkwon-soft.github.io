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

![Four Black Moor goldfish characters: Inky, Flip, Mochi, and Bubbles](/assets/img/kurodeme/characters.jpg)

## Meet the Four Goldfish

| Character | Signature Look | Personality |
| :--- | :--- | :--- |
| **Inky** | Tiny round gold glasses | Serious analyst who always gives commentary |
| **Flip** | Red sports headband | Impatient challenger who brags too early |
| **Mochi** | Chubby belly & green leaf hat | Laid-back foodie who only cares about pellets |
| **Bubbles** | Smallest fish & yellow star clip | Dreamy baby goldfish blowing tiny bubbles |

## Episodes

{% assign live_en = site.en_posts | where_exp: 'p', 'p.date <= site.time' %}
{% assign shorts_posts = live_en | where_exp: 'p', 'p.categories contains "Kurodeme Shorts"' | sort: 'date' | reverse %}
{% if shorts_posts.size > 0 %}
{% for p in shorts_posts %}
- **{{ p.date | date: "%Y-%m-%d" }}** — [{{ p.title }}]({{ p.url }})
  <br><small>{{ p.description }}</small>
{% endfor %}
{% else %}
New episodes are coming soon.
{% endif %}

## Watch & Play

- **Play all web games & apps:** [fadongkwon.com/play/](https://fadongkwon.com/play/)
- **Instagram (EN):** [@fadongkwon.en](https://www.instagram.com/fadongkwon.en/)
- **X (EN):** [@fadongkwon_en](https://x.com/fadongkwon_en)
