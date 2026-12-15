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

![구로데미 4마리 캐릭터 시트 — 깜지, 파닥, 통통, 몽글](/assets/img/kurodeme/characters.jpg)

## 어항 속 구로데미 4마리 소개

| 이름 | 구분 포인트 | 성격 |
| :--- | :--- | :--- |
| **깜지 (Inky)** | 동그란 금테 안경 | 진지하게 앱을 분석하고 훈수 두는 첫째 |
| **파닥 (Flip)** | 빨간 스포츠 헤어밴드 | 성격 급하고 자신감 넘치는 둘째 |
| **통통 (Mochi)** | 통통한 배 & 초록 수초 잎 | 밥 시간과 사료에만 진심인 먹보 셋째 |
| **몽글 (Bubbles)** | 제일 작은 체형 & 노란 별핀 | 멍하니 거품을 뿜는 몽상가 막내 |

## 에피소드 목록

{% assign shorts_posts = site.categories['Kurodeme Shorts'] | sort: 'date' | reverse %}
{% if shorts_posts and shorts_posts.size > 0 %}
{% for p in shorts_posts %}
- **{{ p.date | date: "%Y-%m-%d" }}** — [{{ p.title }}]({{ p.url }})
  <br><small>{{ p.description }}</small>
{% endfor %}
{% else %}
곧 첫 에피소드가 올라옵니다.
{% endif %}

## 바로 플레이 & 채널

- **웹에서 바로 실행하기:** [fadongkwon.com/play/](https://fadongkwon.com/play/)
- **Threads (KR):** [@fadongkwon.soft](https://www.threads.com/@fadongkwon.soft)
- **Instagram (EN):** [@fadongkwon.en](https://www.instagram.com/fadongkwon.en/)
