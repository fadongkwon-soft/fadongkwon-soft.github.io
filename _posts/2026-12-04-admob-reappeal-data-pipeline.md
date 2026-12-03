---
title: "AdSense/AdMob 계정 정지 재이의신청을 위한 반박 데이터 파이프라인 구축기"
description: "기존 이의신청 거절 이후, 단순 소명 대신 GA4 3개 속성의 맞춤 측정기준(install_source, trust_state)과 Unity LevelPlay API 데이터를 교차 검증해 객관적 반박 근거를 모으도록 설계한 기록입니다."
date: 2026-12-04 00:30:00 +0900
categories: [Devlog, Retrospective]
tags: [애드몹, 무효트래픽, 애널리틱스, 수익화, 레벨플레이, 1인개발자, 개발일지]
pin: false
image:
  path: /assets/img/20261204_admob-reappeal-data-pipeline/cover.png
  alt: AdMob 재이의신청 반박 데이터 파이프라인 구축 요약 커버
alt_url: /posts/admob-reappeal-data-pipeline/
---

지난 글([Google Ads 이의신청 거절 기록](/ko/posts/google-ads-appeal-rejected/)) 이후, Android 광고 수익은 Unity LevelPlay 전환으로 이미 복구 트랙에 올려두었습니다. 하지만 AdSense/AdMob 계정 중지 건을 그대로 덮어두기 전에 **마지막 1회 재이의신청이 가능한지**, 그리고 재이의신청이 받아들여질 경우 **비게임(AdMob) / 게임(Unity Ads) 이원화 전략**을 가져갈 수 있을지 냉정하게 검토해 보았습니다.

## 1. 감정적 호소 대신 "데이터로 반박 가능한가?"부터 점검

이미 한 차례 이의신청이 거절된 상태에서 같은 내용의 소명서를 다시 내는 것은 의미가 없습니다. 메일함의 기존 회신 내역과 Play Console·LevelPlay 수치를 다시 대조해 본 결과, 핵심 쟁점은 **정상 사용자 트래픽과 비정상(외부 자동화·검수 봇) 클릭을 얼마나 명확히 분리해 증명할 수 있는가**였습니다.

그래서 바로 이의신청을 넣는 대신, **2주간 실제 운영 데이터를 쌓아 반박 근거를 확보하는 파이프라인**을 먼저 깔기로 했습니다.

## 2. GA4 맞춤 측정기준 + LevelPlay API 교차 검증 설계

12월 2일, 두 축으로 데이터 수집 장치를 세팅했습니다.

1. **GA4 3개 속성(`fdk-play-1/2/3`) 맞춤 측정기준 등록**
   - `install_source` (`play` vs `other`/`unknown`)와 `trust_state`를 맞춤 측정기준으로 등록했습니다.
   - `mini_ad_impression`과 `mini_ad_click` 이벤트를 설치 출처 및 신뢰 상태별로 분리 집계해, Google Play 정상 설치 경로와 비정상 경로를 숫자로 가를 수 있게 했습니다.
2. **LevelPlay API 대조 데이터 확보**
   - `KR` 정상 배너 트래픽(CTR `0.37~0.85%`)과 `US`·`IN2025`(Android 11) 구간에서 잡히는 외부 자동화/검수 봇 클릭(`$0.00`)을 분리 추출해, 무효 클릭의 출처가 개발자나 정상 유저가 아님을 보여줄 보조 자료로 묶었습니다.

## 3. 12월 16일 후속 점검 태스크 고정

데이터가 최소 2주 이상 쌓여야 통계적 의미가 생기기 때문에, [admob-appeal-draft-v2-2026-11-24.md](file:///d:/Workspace/revenue-ledger/admob-appeal-draft-v2-2026-11-24.md) 초안을 준비해 두고 [execution-checklist.html](file:///d:/Workspace/revenue-ledger/execution-checklist.html)의 **T0(마감이 걸린 운영 과제)** 섹션에 후속 점검 항목(`admob-reappeal-evidence-check`)을 등록했습니다.

- **점검 예정일:** 12월 16일
- **결정 기준:** GA4 분리 수치와 LevelPlay 대조 데이터가 충분히 설득력 있게 나오면 마지막 1회 재이의신청을 제출하고, 근거가 약하면 Unity LevelPlay 단일 체제로 깔끔하게 매듭짓는 투트랙 전략입니다.

> 계정 정지 이의신청에서 가장 흔한 실수는 **"나는 억울하다"는 문장만 길게 쓰는 것**입니다. 심사를 통과할 수 있는 유일한 무기는 플랫폼이 부정하지 못할 **분리 계측 데이터**뿐입니다.
{: .prompt-info }
