---
title: "구로데미 4마리 숏폼 제작 파이프라인: 캐릭터 IP부터 한/영 1화 조립까지"
description: "120여 개 앱을 홍보하는 숏폼을 매일 꾸준히 만들기 위해 검은 출목금(구로데미) 4마리 캐릭터 IP와 스타일 가이드를 정의하고, AI 컷·실제 플레이 녹화·보이스·자막을 한/영 2버전으로 자동 조립해 1화를 공개한 기록입니다."
date: 2026-12-09 23:00:00 +0900
categories: [Devlog, Engineering]
tags: [마케팅, 자동화, AI에이전트, 1인개발자, 개발일지]
pin: false
image:
  path: /assets/img/20261209_kurodeme-shorts-ip-pipeline/cover.jpg
  alt: 구로데미 4마리 숏폼 제작 파이프라인 요약 커버
alt_url: /posts/kurodeme-shorts-ip-pipeline/
---

앱 플레이 화면만 잘라 올리는 홍보 영상은 금방 피로감이 옵니다. 반대로 매번 새 콘셉트로 숏폼을 기획하면 1인 개발자 입장에서는 제작 속도가 따라가지 못합니다. 그래서 **고정된 캐릭터 세계관**을 하나 만들고, 그 안에서 매일 다른 앱을 자연스럽게 소개하는 **구로데미 4마리 숏폼 시리즈**를 시작했습니다.

## 1. 완성된 1화 「번호 낚시」 바로 보기 (한/영)

어항 속 구로데미 4마리가 집사가 만든 [번호 낚시](https://fadongkwon.com/play/lotto-fishing/) 앱을 보고 "우리를 낚으려는 거냐"고 오해하는 첫 번째 에피소드입니다. 하나의 마스터 영상에서 한국어 버전과 글로벌 영어 버전을 동시에 출력하고, 두 영상 모두 6개국어 자막(CC)까지 붙였습니다.

### 한국어 버전 (YouTube Shorts)

{% include embed/youtube.html id='XVjlcFM8c8Q' %}

- YouTube Shorts 바로 보기: [구로데미 4마리 1화 한국어 버전](https://youtube.com/shorts/XVjlcFM8c8Q)

### 글로벌 영어 버전 (YouTube Shorts)

{% include embed/youtube.html id='DO9cBDxoCFM' %}

- YouTube Shorts 바로 보기: [Episode 1 English Version](https://youtube.com/shorts/DO9cBDxoCFM)

## 2. 캐릭터 IP 설계와 스타일 가이드 고정

AI 이미지로 시리즈 영상을 만들 때 가장 큰 난관은 **매 컷마다 캐릭터 얼굴과 화풍이 달라지는 문제**입니다. 이를 해결하기 위해 제작 전에 먼저 스타일 가이드와 기준 레퍼런스 시트를 고정했습니다.

![구로데미 4마리 캐릭터 마스터 시트](/assets/img/20261209_kurodeme-shorts-ip-pipeline/kurodeme-sheet.jpg)
_구로데미 4마리(깜지·파닥·통통·몽글) 기준 레퍼런스 시트_

- **화풍 고정 토큰:** 3D 픽사 + 부드러운 클레이 질감, 매트한 검은 비늘, 반짝이는 큰 출목 눈, 햇살 드는 파스텔 수조 배경을 모든 생성 프롬프트에 공통 적용했습니다.
- **단체 시트 + 개별 레퍼런스 분리:** 4마리가 함께 나오는 컷은 통합 시트를, 단독·2인 컷은 개별 캐릭터 이미지를 첨부해 외형 일관성을 유지합니다.

| 캐릭터 (한/영) | 성격 포지션 | 시각 포인트 | 보이스 톤 |
|---|---|---|---|
| **깜지 / Inky** | 분석파 · 훈수꾼 | 얇은 금테 안경 | 차분하고 또랑또랑한 기본 톤 |
| **파닥 / Flip** | 성격 급한 도전파 | 빨간 스포츠 머리띠 | 빠른 속도의 하이텐션 |
| **통통 / Mochi** | 먹보 · 현실주의 | 통통한 체형 + 머리 위 작은 나뭇잎 | 느긋한 중저음 |
| **몽글 / Bubbles** | 몽상가 · 운세/뽑기파 | 절반 크기 막내 + 노란 별 핀 | 아기 같은 몽환 하이톤 |

## 3. 한/영 2버전 동시 출력 파이프라인

처음부터 국내용과 글로벌용을 따로 편집하면 작업량이 두 배가 됩니다. 물고기 캐릭터는 작은 입을 뻐끔거리는 형태라 한국어·영어 간 립싱크 차이가 거의 눈에 띄지 않는다는 점에 착안해 **마스터 영상 1본 재사용 구조**를 잡았습니다.

1. **9:16 마스터 영상 조립:** AI 캐릭터 컷 3~4개 + 실제 앱 웹 플레이 자동 녹화 컷 1개 + 자체 생성한 배경음악(BGM)과 물방울 효과음까지 합친 무대사 마스터를 만듭니다.
2. **한국어·영어 오디오 & 자막 분기:** 같은 마스터 영상 위에 캐릭터별 톤을 맞춘 한국어 보이스·자막을 얹으면 국내용 1본, 영어 보이스·자막을 얹으면 글로벌용 1본이 동시에 완성됩니다.
3. **SNS 채널 동시 공개:** 완성된 1화는 [YouTube(한)](https://youtube.com/shorts/XVjlcFM8c8Q) · [YouTube(영)](https://youtube.com/shorts/DO9cBDxoCFM) · [Instagram(한)](https://www.instagram.com/fadongkwon.soft/) · [Instagram(영)](https://www.instagram.com/fadongkwon.en/) · [Threads](https://www.threads.com/@fadongkwon.soft) · [TikTok](https://www.tiktok.com/@fadongkwon.com) · [X(한)](https://x.com/FadongkwonSoft) · [X(영)](https://x.com/fadongkwon_en)까지 한/영 전 채널에 동시 공개했습니다.

> 초반에 스타일 가이드와 자동 조립 파이프라인을 잡아두니, 2화(구슬 레이스), 3화(칼로리 사전), 4화(반응속도 챌린지)로 이어지는 1주차 로드맵도 대본과 컷만 바꿔 빠르게 찍어낼 수 있는 구조가 되었습니다.
{: .prompt-info }
