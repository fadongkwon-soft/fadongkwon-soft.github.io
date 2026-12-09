---
title: "한/영 10개 SNS 채널 동시 운영과 6개국어 유튜브 자막 자동 업로드"
description: "기존 한국어 3채널 자동화에서 YouTube 쇼츠와 Instagram 릴스를 추가하고, 영어 전용 브라우저 프로파일을 분리해 한/영 총 10개 SNS 채널과 유튜브 6개국어 자막까지 한 번에 게시하는 글로벌 배포 구조를 완성했습니다."
date: 2026-12-09 10:00:00 +0900
categories: [Automation, Engineering]
tags: [자동화, 마케팅, 워크플로우, 1인개발자, 개발일지]
pin: false
image:
  path: /assets/img/20261209_global-ten-channel-sns-automation/cover.jpg
  alt: 한/영 10개 SNS 채널 동시 운영 및 6개국어 자막 자동 업로드 요약 커버
alt_url: /posts/global-ten-channel-sns-automation/
---

앞서 Threads·TikTok·X 3개 채널로 시작한 한국어 홍보 자동화를 이번에 **YouTube 쇼츠**와 **Instagram 릴스**까지 넓혔고, 여기에 더해 **글로벌 영어 전용 채널 5개**를 그대로 대칭 구성해 **총 10개 SNS 채널**을 운영하는 체제로 확장했습니다.

## 1. 플랫폼별 한/영 계정 분리 구성

한국어 계정 하나에 영어 영상을 섞어 올리면 알고리즘이 타깃 언어권을 헷갈려 노출이 분산됩니다. 그래서 플랫폼 특성에 맞춰 가장 관리 부담이 적은 방식으로 계정을 분리했습니다.

| 플랫폼 | 영어 채널 분리 방식 | 한국어 / 글로벌 채널 링크 |
|---|---|---|
| **YouTube Shorts** | 기존 구글 계정 내 **브랜드 계정** | [한국어 1화](https://youtube.com/shorts/XVjlcFM8c8Q) · [글로벌 영어 1화](https://youtube.com/shorts/DO9cBDxoCFM) |
| **Instagram Reels** | 앱 내 **멀티프로필(계정 추가)** | [@fadongkwon.soft](https://www.instagram.com/fadongkwon.soft/) · [@fadongkwon.en](https://www.instagram.com/fadongkwon.en/) |
| **Threads** | 인스타 멀티프로필 즉시 연동 | [@fadongkwon.soft](https://www.threads.com/@fadongkwon.soft) · [@fadongkwon.en](https://www.threads.com/@fadongkwon.en) |
| **TikTok** | 별도 영어 전용 계정 | [@fadongkwon.com](https://www.tiktok.com/@fadongkwon.com) · 글로벌 영어 계정 |
| **X (트위터)** | 별도 영어 전용 계정 | [@FadongkwonSoft](https://x.com/FadongkwonSoft) · [@fadongkwon_en](https://x.com/fadongkwon_en) |

## 2. 한/영 자동화 브라우저 프로파일 분리

자동 업로드 도구가 한국어 계정과 영어 계정을 오가며 로그인 세션을 덮어쓰면 매번 재인증이 필요합니다. 이를 막기 위해 **한국어 전용 자동화 브라우저 세션**과 **영어 전용 자동화 브라우저 세션**을 서로 다른 디버깅 포트와 독립 프로파일로 완전히 분리했습니다.

- 두 세션이 동시에 떠 있어도 쿠키나 로그인이 전혀 충돌하지 않습니다.
- 에피소드 1편이 완성되면 한국어 5개 채널(YouTube·Instagram·TikTok·Threads·X)과 영어 5개 채널에 각각 맞는 언어의 영상·캡션·해시태그를 순차 게시합니다.
- 모든 캡션은 광고성 상투어를 피하고, 1인 개발자 시점의 담백한 구어체로 작성하는 기준을 동일하게 적용했습니다.

## 3. 유튜브 6개국어 자막 자동 업로드 & 실제 결과물

글로벌 영어 채널은 영어권에만 머무르지 않도록 **한국어·영어 쇼츠 양쪽 모두 6개국어 자막(한국어·영어·일본어·스페인어·포르투갈어·인도네시아어)**을 자동 등록하는 단계까지 붙였습니다. 아래 글로벌 영어 쇼츠에서 우측 상단 자막(CC) 메뉴를 열면 6개 언어가 모두 반영된 것을 직접 확인할 수 있습니다.

{% include embed/youtube.html id='DO9cBDxoCFM' %}

> 영상은 한/영 2본만 만들지만, 유튜브 다국어 자막과 10개 채널 자동 배포가 맞물리면서 1인 개발자 혼자서도 글로벌 멀티플랫폼 숏폼 운영이 현실적인 루틴이 되었습니다.
{: .prompt-info }
