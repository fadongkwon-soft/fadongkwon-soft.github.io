---
# ⚠️ title 을 비우면 Chirpy 가 **파일명에서 제목을 유도**한다 —
#    파일명이 ko-*.md 라 h1 이 "Ko About" 처럼 나간다(2026-09-11 실제로 겪음).
#    _tabs 의 모든 파일은 title 을 명시할 것(i18n_structcheck 가 검사한다).
title: 소개
description: 퇴근 후 게임·앱·웹 플레이·구로데미 숏츠를 만드는 1인 개발자 파동권소프트 소개와 이 사이트 안내.
# the default layout is 'page'
icon: fas fa-info-circle
order: 1
alt_url: /about/
permalink: /ko/about/
---

{% assign shorts_cnt = site.categories['Kurodeme Shorts'] | where_exp: 'p', 'p.youtube_id' | size %}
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
  <a class="about-stat" href="/ko/games/">
    <span class="about-stat-num">{{ site.data.apps_games | size }}종</span>
    <span class="about-stat-label">GAMES</span>
    <span class="about-stat-sub">보드·퍼즐·아케이드·스포츠</span>
  </a>
  <a class="about-stat" href="/ko/apps/">
    <span class="about-stat-num">{{ site.data.apps_others | size }}종</span>
    <span class="about-stat-label">APPS</span>
    <span class="about-stat-sub">학습·자격증·운세·생활</span>
  </a>
  <a class="about-stat" href="/ko/play/">
    <span class="about-stat-num">{{ site.data.web_play_ids | size }}종</span>
    <span class="about-stat-label">WEB PLAY</span>
    <span class="about-stat-sub">설치 없이 브라우저 실행</span>
  </a>
  <a class="about-stat" href="/ko/shorts/">
    <span class="about-stat-num">{{ shorts_cnt }}편</span>
    <span class="about-stat-label">SHORTS</span>
    <span class="about-stat-sub">구로데미 3D 숏폼 시리즈</span>
  </a>
</div>
{:/nomarkdown}

## 운영자 소개

![Fadongkwon Soft](/assets/img/about/Logo_w_text_3.png){: width="320" .normal}

안녕하세요. **파동권소프트(Fadongkwon Soft)**를 운영하는 1인 개발자입니다.

본업은 Data Scientist이고, 아이 둘을 키우는 아빠입니다. 2024년 말부터 퇴근 후 시간과 주말을 이용해 혼자 앱을 만들어 출시하고 있습니다. 기획부터 개발, 디자인, 스토어 등록, 웹 플레이 운영, 숏폼 제작, 이 블로그 관리까지 전부 직접 하고 있습니다.

시작한 계기는 특별하지 않습니다. 아이를 키우며 늘어나는 비용을 보다가, 시간을 들여 쌓아둘 수 있는 자산을 만들고 싶었습니다. 아이 학습용 앱 하나로 시작한 작업이 어느덧 {{ site.data.apps_count }}개 이상의 게임·앱과 웹 플레이, 그리고 어항 속 금붕어들이 등장하는 숏폼 시리즈로까지 이어졌고, 그 과정에서 겪고 배운 모든 것을 이 블로그에 기록하고 있습니다.

## 이름의 유래

- 아이들의 이름은 **류O**입니다.
- 어릴 때 스트리트 파이터 오락기를 즐겨 했고, 그 게임에는 **류(Ryu)**라는 캐릭터가 있습니다.
- 류의 대표 기술인 기 파동을 쏘는 동작은 일본어로 '하도켄'이지만, 한국에서는 **파동권(Padongkwon)**으로 불렸습니다.
- 저는 아이들의 아버지이니 'Pa'를 그대로 둘 수도 있었지만, 가족(Family)을 함께 담으려고 'Fa'로 바꿨습니다.
- 그렇게 **Fadongkwon**이 되었습니다.

## 로고

Fadongkwon의 **F**는 게임에서 그 기술을 쓸 때의 조이스틱 조작 순서와 기 파동의 모양을 겹쳐 만들었습니다.

![스트리트 파이터 조이스틱 조작과 파동권 로고](/assets/img/about/streetfighter.png){: width="350" .normal}

## 이 사이트에서 다루는 것

이 사이트는 파동권소프트의 **앱·게임 허브**이자, 1인 개발자로서 부딪히고 배운 과정을 남기는 **작업 기록장**입니다. 크게 네 가지를 다룹니다.

**1. 게임·앱 카탈로그 & 브라우저 바로 플레이**
보드·퍼즐·아케이드·두뇌·스포츠·카드·공성전 미니게임부터 아이들을 위한 한글·수학·영어 몬스터즈, 자격증 문제은행, 건강·주말생활·운세·모임용 앱까지 총 **{{ site.data.apps_count }}개**의 앱과 게임을 소개합니다. **[GAMES](/ko/games/)**와 **[APPS](/ko/apps/)** 목록은 공용 레지스트리와 연동되어 새 앱이 출시될 때마다 자동으로 최신 상태를 유지합니다. 설치 없이 브라우저에서 바로 해볼 수 있는 **{{ site.data.web_play_ids | size }}종**은 **[PLAY](/ko/play/)**에 모아 두었습니다.

**2. 1인 개발·운영 기록**
앱 8개로 시작했던 초창기 시행착오([직장인 1인 개발, 앱 8개를 출시하며 배운 것들](/ko/posts/solo-dev-8-apps/))에서 출발해, 이제는 100개가 넘는 앱을 혼자 만들고 유지하는 실전 과정을 기록합니다. 스토어 심사 대응, 토스 테마별 허브앱 전환([허브 전환기](/ko/posts/toss-hub-conversion/)), 공통 빌드·배포 자동화, 웹 플레이 확장, 수익화 및 플랫폼 정책 대응 등 국내 자료가 적은 주제일수록 실제 수치와 경험을 바탕으로 자세히 씁니다. 전체 글은 **[개발 기록](/ko/archives/)**과 **[카테고리](/ko/categories/)**에서 볼 수 있습니다.

**3. 구로데미 숏츠**
책상 옆 어항에서 키우는 검정 툭눈금붕어(구로데미) 유어 4마리—**깜지·파닥·통통·몽글**이 집사가 만든 게임과 앱을 구경하며 훈수를 두는 짧은 3D 애니메이션 시리즈입니다. 한국어·영어 채널로 연재하며, **[SHORTS](/ko/shorts/)**에서 모든 에피소드를 감상하고 소개된 게임을 바로 플레이할 수 있습니다.

**4. 학습·시험 정보 & 타로 카드 의미 사전**
아이의 한글·연산·영어 학습을 도우며 정리한 내용과 자격시험 준비에 필요한 제도·공부법 정보를 씁니다. 타로 앱(타로 운세·운세 타로핑)에 쓰이는 카드 **78장**의 직접 제작한 그림과 전통 라이더-웨이트 도상 기반 해석을 한 장씩 풀어 쓴 **[타로 카드 의미 사전](/ko/tarot/)**도 언제든 찾아볼 수 있습니다.

## 어디서 이용할 수 있나요

파동권소프트의 앱과 게임은 세 곳에서 만날 수 있습니다.

- **웹 브라우저 ([PLAY](/ko/play/))**: 스마트폰·태블릿·PC 어디서나 설치 없이 바로 실행할 수 있습니다(현재 **{{ site.data.web_play_ids | size }}종**).
- **Google Play**: 개별 앱과 테마별 허브 앱을 모두 제공합니다(현재 **{{ site.data.apps_play_count }}개** 라이브).
- **앱인토스(토스 미니앱)**: 테마별 **파동권 허브**(한판승부·퍼즐카페·오락실·뇌나이·올림픽·몬스터즈·행운연구소·하루상식·복불복·퀴즈한마당·건강생활·주말생활·자격증 등) 중심으로 통합 운영하고 있습니다(현재 **{{ site.data.apps_toss_count }}개** 라이브, 허브 내 수록 앱 포함).

> 게임은 **[GAMES](/ko/games/)**, 그 외 앱은 **[APPS](/ko/apps/)**, 브라우저 바로 하기는 **[PLAY](/ko/play/)**에서 볼 수 있습니다. 한글·수학·영어 몬스터즈 같은 아동·학습용 앱은 광고 없이 제공합니다.
{: .prompt-tip }

## 채널 & 문의

앱 오류 신고, 기능 제안, 협업 문의는 **이메일 [admin@fadongkwon.com](mailto:admin@fadongkwon.com)** 으로 받습니다. 앱에서 발견한 버그는 어떤 기기에서 어떤 상황이었는지 함께 알려주시면 훨씬 빨리 고칠 수 있습니다.

새 앱 소식과 구로데미 숏츠는 아래 공식 채널에도 올리고 있습니다. 다만 **문의는 이메일이 가장 확실합니다** — SNS 메시지는 확인이 늦을 수 있습니다.

- **YouTube**: [한국어 채널 (@fadongkwon-soft)](https://www.youtube.com/channel/UCu2LIBb6Tmhh6_7Q4xoMqnA) · [영어 채널 (@fadongkwon-en)](https://www.youtube.com/channel/UCgKyTAQjqKJ7zw9NLmTxwVQ)
- **Instagram**: [@fadongkwon.soft](https://www.instagram.com/fadongkwon.soft/) (KR) · [@fadongkwon.en](https://www.instagram.com/fadongkwon.en/) (EN)
- **Threads / X / TikTok**: [Threads](https://www.threads.com/@fadongkwon.soft) · [X](https://x.com/FadongkwonSoft) · [TikTok](https://www.tiktok.com/@fadongkwon.com)

개인정보 처리에 관한 내용은 [개인정보처리방침](/ko/privacy/)에 정리해 두었습니다. 이 블로그와 웹 플레이는 별도의 웹 광고 없이 운영하며, 모바일 앱은 아동·학습용 무광고 앱을 제외한 일부 앱의 인앱 광고를 통해 운영 비용을 충당하고 있습니다.
