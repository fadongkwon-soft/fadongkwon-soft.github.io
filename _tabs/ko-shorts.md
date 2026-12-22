---
title: 구로데미 숏츠
description: >-
  책상 옆 어항에 사는 구로데미 유어 4마리(깜지·파닥·통통·몽글)가
  집사가 만든 앱과 웹 게임을 하나씩 훔쳐보는 짧은 3D 애니메이션 시리즈입니다.
icon: fas fa-fish
order: 3
alt_url: /shorts/
permalink: /ko/shorts/
---

책상 옆 어항에서 애정을 가지고 키우고 있는 구로데미(검정 툭눈금붕어) 유어 4마리가 제가 앱을 만들 때마다 유리창에 딱 붙어 쳐다보길래, 아예 짧은 숏폼 시리즈로 만들어 보았습니다.

## 어항 속 구로데미 4마리 소개

![구로데미 4마리 캐릭터 시트 — 깜지, 파닥, 통통, 몽글](/assets/img/kurodeme/characters.jpg)

| 이름 | MBTI | 구분 포인트 | 성격 |
| :--- | :---: | :--- | :--- |
| **깜지 (Inky)** | `INTJ` | 동그란 금테 안경 | 진지하게 앱을 분석하고 훈수 두는 첫째 |
| **파닥 (Flip)** | `ESTP` | 빨간 스포츠 헤어밴드 | 성격 급하고 자신감 넘치는 둘째 |
| **통통 (Mochi)** | `ISFP` | 통통한 배 & 초록 수초 잎 | 밥 시간과 사료에만 진심인 먹보 셋째 |
| **몽글 (Bubbles)** | `INFP` | 제일 작은 체형 & 노란 별핀 | 멍하니 거품을 뿜는 몽상가 막내 |

## 바로 플레이 & 채널

- **웹에서 바로 실행하기:** [fadongkwon.com/play/](https://fadongkwon.com/play/)
- **YouTube (KR):** [@fadongkwon-soft](https://www.youtube.com/channel/UCu2LIBb6Tmhh6_7Q4xoMqnA)
- **YouTube (EN):** [@fadongkwon-en](https://www.youtube.com/channel/UCgKyTAQjqKJ7zw9NLmTxwVQ)
- **Threads (KR):** [@fadongkwon.soft](https://www.threads.com/@fadongkwon.soft)
- **Instagram (EN):** [@fadongkwon.en](https://www.instagram.com/fadongkwon.en/)

## 에피소드 바로 보기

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

{% assign shorts_posts = site.categories['Kurodeme Shorts'] | where_exp: 'p', 'p.youtube_id' | sort: 'date' | reverse %}
{% if shorts_posts and shorts_posts.size > 0 %}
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
        {% if p.play_url %}<a class="shorts-btn primary" href="{{ p.play_url }}" target="_blank" rel="noopener">바로 플레이</a>{% endif %}
        <a class="shorts-btn" href="{{ p.url }}">글 보기</a>
      </div>
    </div>
  </article>
{% endfor %}
</div>
{% else %}
곧 첫 에피소드가 올라옵니다.
{% endif %}
