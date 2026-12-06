---
# ⚠️ layout 을 빼면 페이지가 **사이트 껍데기 없이** 나간다 — /ko/apps/ 와 같은 함정(2026-09-11).
layout: page
title: GAMES — 만든 게임
description: 파동권소프트 게임 전체와 Google Play·앱인토스 각각의 출시 현황입니다. 공용 레지스트리에서 자동으로 만들어지므로 항상 최신입니다.
alt_url: /games/
permalink: /ko/games/
---

<!-- 2026-10-09 APPS 를 GAMES · APPS 둘로 나눴다(사용자 결정). 이 목록도 손으로 고치지 않는다 —
     apps.csv 를 _plugins/apps-registry.rb 가 읽어 apps_games 로 넘긴다. 게임 판정은 tags 의 '게임' +
     사이트에서만 게임으로 보이는 SITE_GAME_IDS(병 돌리기·주스 스피너). 토스 칸은 on_toss 를 먼저 본다
     (랜딩만 있고 미출시인 앱이 있다 — /ko/apps/ 의 주석 참조). -->

아래 목록은 모든 앱이 함께 쓰는 레지스트리에서 자동으로 만들어집니다. 새 게임이 라이브가 되면 이 페이지도 같이 갱신됩니다. 스토어 두 칸은 각각 따로 표시합니다 — 한쪽에만 나와 있거나, 앱인토스에서는 허브 안에서만 이용하는 게임이 있기 때문입니다.

**게임 {{ site.data.apps_games | size }}개** — Google Play {{ site.data.apps_games | where: 'on_play', true | size }}개, 앱인토스 {{ site.data.apps_games | where: 'on_toss', true | size }}개 라이브이고, 앱인토스 허브 안에서 이용하는 게임이 {{ site.data.apps_games | where_exp: 'a', 'a.toss_hub' | size }}개 더 있습니다. 최근 출시 순입니다.

> 앱인토스에서는 2026년 10월 26일부터 비슷한 앱을 **파동권 허브** 하나로 묶어 냅니다. 토스의 미니앱 노출 방식이 바뀌고 계정당 등록할 수 있는 앱 수도 한도에 닿아, 기존 개별 앱 자리를 허브로 바꿨기 때문입니다. 그래서 앱인토스 칸에 '○○에서'라고 적힌 항목은 그 허브 안에서 그대로 이용할 수 있고, 예전 링크로 들어가도 허브가 열립니다. 자세한 이야기는 [허브 전환기](/ko/posts/toss-hub-conversion/)에 적었습니다.
{: .prompt-info }

{::nomarkdown}
{% include apps-card-grid.html items=site.data.apps_games lang='ko' %}
{:/nomarkdown}

**게임 이름을 누르면 그 게임의 소개 글로 갑니다**(소개 글이 아직 없는 게임은 링크가 없습니다). 학습·시험 대비·운세 앱은 [APPS](/ko/apps/)에, 브라우저에서 바로 해볼 수 있는 것은 [PLAY](/ko/play/)에 있습니다. 각 게임을 만들며 겪은 이야기는 [개발 기록](/ko/archives/)에 적어 두었습니다.

{% include apps-direct-links.html %}
