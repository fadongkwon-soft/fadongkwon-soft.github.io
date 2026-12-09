---
title: "Play 게임즈 서비스(PGS) v2 SDK 22.1.0 업그레이드와 앱 초기화 구조 개선"
description: "Google Play 게임즈 서비스(PGS) v2 SDK를 22.1.0으로 업그레이드하고, 공식 권장대로 Application.onCreate 시점에 초기화하도록 안드로이드 공용 구조를 개선해 스카이 점프와 벽돌깨기부터 실배포한 기록입니다."
date: 2026-12-09 14:00:00 +0900
categories: [Devlog, Engineering]
tags: [구글플레이, 안드로이드, 디버깅, 1인개발자, 개발일지]
pin: false
image:
  path: /assets/img/20261209_pgs-v2-sdk-upgrade-and-init/cover.jpg
  alt: Play 게임즈 서비스 v2 SDK 22.1.0 업그레이드 및 초기화 구조 개선 요약 커버
alt_url: /posts/pgs-v2-sdk-upgrade-and-init/
---

안드로이드 게임의 리더보드·업적 연동을 담당하는 **Google Play Games Services(PGS) v2 SDK**를 최신 버전인 **22.1.0**으로 업그레이드하면서, 그동안 액티비티 생명주기 안에서 처리하던 초기화 위치까지 공식 권장 구조로 함께 정비했습니다.

## 1. 왜 `Application.onCreate`로 옮겼는가

PGS v2 공식 문서는 `PlayGamesSdk.initialize(this)`를 개별 화면(`Activity`)이 아니라 **앱 프로세스가 시작되는 `Application.onCreate()`에서 단 한 번 호출**할 것을 권장합니다.

- 액티비티가 화면 회전이나 백그라운드 복귀로 재생성될 때 초기화 타이밍이 꼬이거나 불필요하게 중복 호출되는 여지를 원천적으로 없앨 수 있습니다.
- 모노레포 안드로이드 셸에 전용 `Application` 클래스를 추가하고 매니페스트에 등록해, 100개가 넘는 모든 플레이버(개별 앱·허브 앱)가 동일한 초기화 경로를 타도록 일괄 적용했습니다.

## 2. 브리지 정리 & 실배포 검증

SDK 버전 상향과 초기화 분리에 맞춰 웹뷰와 네이티브 리더보드를 잇는 브리지 코드도 군더더기를 걷어냈습니다.

- **선행 배포 검증:** 공용 셸을 바꾼 뒤 모든 앱을 한꺼번에 올리기 전에, 아케이드 대표 앱인 **[스카이 점프](https://fadongkwon.com/play/sky-jump/)(1.2.3)**와 **[벽돌깨기](https://fadongkwon.com/play/breakout/)(1.2.4)** 두 종을 먼저 빌드해 Google Play에 배포하고 정상 로그인 및 리더보드 호출을 확인했습니다.
- 이후 업데이트되는 모든 안드로이드 게임과 허브 앱은 별도 수정 없이 자동으로 PGS v2 22.1.0과 안정화된 초기화 구조를 물려받게 됩니다.

> 공용 셸을 쓰는 모노레포의 가장 큰 장점은, 이런 SDK 업그레이드와 생명주기 개선을 한 번만 제대로 해두면 전 앱의 안정성이 함께 올라간다는 점입니다.
{: .prompt-info }
