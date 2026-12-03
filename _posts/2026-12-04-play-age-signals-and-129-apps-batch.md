---
title: "Play Age Signals API 선제 반영과 129개 앱 일괄 관리·배치 배포"
description: "Google Play의 미국·브라질 연령 보증법 사전 안내 메일을 받고 공통 안드로이드 래퍼에 Play Age Signals API(0.0.6)를 선제 반영한 과정과, registry/apps.csv 129종 전수 출시 점검 및 Batch 9 10종 AAB 일괄 빌드·배포 기록입니다."
date: 2026-12-04 00:50:00 +0900
categories: [Devlog, Engineering]
tags: [구글플레이, 안드로이드, 앱출시, 자동화, 정책변경, 1인개발자, 개발일지]
pin: false
image:
  path: /assets/img/20261204_play-age-signals-and-129-apps-batch/cover.png
  alt: Play Age Signals 선제 반영과 129개 앱 일괄 관리 요약 커버
alt_url: /posts/play-age-signals-and-129-apps-batch/
---

앱이 100개를 넘어가면 가장 무서운 일은 **플랫폼 정책 변경 시한에 쫓겨 100여 개 앱을 한꺼번에 수정·빌드하는 상황**입니다. 11월 말 Google Play에서 온 연령 보증법 안내 메일을 계기로, 공통 코드에 먼저 반영해 두고 이후 배치 배포마다 자동으로 묻어 나가게 만든 과정을 정리합니다.

## 1. Play Age Signals API 메일 검토: 당장 강제는 아니지만 먼저 심기

11월 26일 Google Play로부터 **「Play Age Signals API 업데이트 및 미국과 브라질의 연령 보증법 지원 서비스 업데이트」** 메일이 왔습니다. 2027년 1월부터 캘리포니아 AB 1043, 브라질 디지털 ECA 시행에 맞춰 해당 지역 사용자의 연령대 신호를 전달할 수 있도록 **Play Age Signals API(베타)**를 확대 출시한다는 안내였습니다.

당장 API 탑재가 강제되는 건 아니었지만, 100개가 넘는 앱을 운영하는 입장에서는 **나중에 기한 임박해서 부랴부랴 고치는 것보다 지금 공통 래퍼에 먼저 심어 두는 편**이 훨씬 안전했습니다.

- **아동용 앱(`adsStubFlavors` 4종):** 이미 광고 SDK·Analytics·결제가 전부 제거되어 있어 영향 없음.
- **공통 안드로이드 래퍼 반영:** `com.google.android.play:age-signals` (`0.0.6`)을 붙이고, 미성년자 신호가 내려올 경우 **AdMob·MAX·LevelPlay·UMP·Firebase Analytics**에서 개인화 광고와 추적을 제한하는 보호 분기를 공통 코드 한 곳에 추가했습니다.
- 대표 flavor(`mathMonsters`, `amazons`, `juiceSpinner`) 컴파일 검증까지 마친 뒤 커밋·푸시해 두었으므로, 앞으로 어떤 앱이든 새로 빌드하면 자동으로 반영됩니다.

## 2. `registry/apps.csv` 129종 전수 출시 점검

12월 1일에는 "혹시 만들어 두고 Google Play에 올리지 않은 앱이 있나?" 싶어 전체 저장소와 [apps.csv](file:///d:/Workspace/Github/fadongkwon-soft.github.io/apps.csv)를 전수 대조했습니다.

- **`registry/apps.csv` (129종):** **129/129 전부 `play=1` (Play 출시 완료)** — 누락 0건.
- **`hubs/` (전체 허브) 및 자격증 CBT:** 전부 `play=1` 완료.
- **의도적 보류 1건:** `games/festival-calendar`(축제 달력)는 공공데이터에 향후 예정 축제가 극소수라 11월 13일 보류 결정 후 `forest-map`(자연휴양림 지도)으로 대체.
- **웹 전용 2종:** `korean-history-quiz`, `nursing-past-quiz`는 `fadongkwon.com` 웹 전용으로 유지.

## 3. Batch 9 10종 Release AAB 일괄 빌드·검증·업로드

새 PC 마이그레이션 복원(`61ba4e5b`) 이후 밀려 있던 앱 업데이트들도 10종 단위 배치로 밀어 내고 있습니다. 12월 3일 진행한 **Batch 9**에서도 10종(`museum-map`, `name-lotto`, `nonsense-quiz` 등)을 한 번에 Release AAB로 빌드하고 서명·매니페스트·버전 코드 검증(`ALL_OK: True`)을 통과시킨 뒤 Google Play 프로덕션 업로드까지 순차 완료했습니다.

> 앱 수가 많을수록 **"나중에 필요할 때 고치자"가 가장 비싼 부채**가 됩니다. 공통 코드 한 곳에 정책 대응을 먼저 심어 두고, 평소 배치 배포 파이프라인에 자연스럽게 태워 보내는 것이 1인 개발자의 유일한 생존 방식입니다.
{: .prompt-info }
