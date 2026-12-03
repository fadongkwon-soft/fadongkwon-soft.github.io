---
title: "매월 1일마다 터지는 수익 장부(revenue-ledger) 리포트 버그와 전수 정합성 검증"
description: "12월 1일 아침 revenue-ledger/update.cmd 실행 시 발생한 report.py 종료 오류의 원인을 수정하고, 토스 52종과 Unity LevelPlay 69개 properties의 app_alias() 매핑 누락이 0건임을 검증한 기록입니다."
date: 2026-12-04 01:00:00 +0900
categories: [Devlog, Engineering]
tags: [자동화, 수익리포트, 레벨플레이, 앱인토스, 디버깅, 1인개발자, 개발일지]
pin: false
image:
  path: /assets/img/20261204_revenue-ledger-first-of-month-bug/cover.png
  alt: 매월 1일 수익 장부 버그 수정 및 정합성 검증 요약 커버
alt_url: /posts/revenue-ledger-first-of-month-bug/
---

12월 1일 아침, 평소처럼 수익 장부(`D:\Workspace\revenue-ledger\update.cmd`)를 돌렸는데 마지막 리포트 단계에서 스크립트가 뚝 끊겼습니다. 마침 얼마 전 Unity LevelPlay 연동을 붙였던 터라 새 코드가 깨진 줄 알고 살펴봤는데, 원인은 **매월 1일에만 나타나는 기존 코드의 함정**이었습니다.

## 1. 왜 매월 1일에만 `report.py`가 죽었을까?

원인은 날짜 경계와 기본 조회 월 처리에 있었습니다.

1. 실행한 날은 `2026-12-01`이지만, 토스와 LevelPlay API 모두 확정 데이터는 **어제(`2026-11-30`)**까지만 [ledger.csv](file:///D:/Workspace/revenue-ledger/ledger.csv)에 저장되어 있었습니다(`12-01`은 아직 진행 중/미집계).
2. [report.py](file:///D:/Workspace/revenue-ledger/report.py)를 인자 없이 실행하면 기본 조회 월을 **이번 달(`2026-12`)**로 잡는데, 해당 월 데이터가 아직 0건이면 `sys.exit(f'{month} 데이터 없음')`으로 즉시 종료해 버렸습니다.
3. 그 결과, 함수 아래쪽에 있던 `summary()`(최근 14일 수익 표 출력)까지 아예 도달하지 못했던 것입니다.

**수정:** 월 인자 없이 실행했을 때 이번 달 데이터가 비어 있으면, 데이터가 존재하는 가장 최근 월(`2026-11`)로 자동 폴백해 `report.md`와 최근 14일 요약을 출력하도록 바꿨습니다. 수정 후 `11-17 ~ 11-30` 최근 14일 합계(토스 `79,089원` + Play `5,037원` = `84,126원`)까지 정상 출력되는 것을 확인했습니다.

## 2. 토스 52종 · Unity LevelPlay 69종 전수 정합성 확인

이참에 "앱이 계속 늘어나는데 수익 장부에서 빠진 앱은 없을까?"도 한 번에 점검했습니다.

- **토스(Apps in Toss):** 워크스페이스 52개 미니앱 전수 조회에서 누락 0건 확인.
- **Unity LevelPlay:**
  - `levelplay_fetch.py`는 개별 앱 순회가 아니라 **계정 전체 일괄 조회 API**(`/mediation/applications/v6/stats`)를 쓰기 때문에, 새 앱이 추가돼도 API 호출 단계에서 빠질 일이 없습니다.
  - `android/levelplay-*.properties` **69개 전체**가 `ledger_lib.app_alias()`에 **69/69 매핑 완료**(`Unmapped: 0건`)되어 있는 것을 확인했습니다.
  - 실제 `11/28~11/30` 조회 대조(`0 new, 97 updated`, 미매핑 경고 0건)에서도 노출 2,046회·\$0.55(약 734원)가 장부와 정확히 일치했습니다.

> **"어제까지만 집계하는" 배치 파이프라인**과 **"이번 달을 기본으로 조회하는" 리포트 스크립트**가 만나면 매월 1일마다 빈 달 오류가 납니다. 월초 폴백 로직 하나를 넣어 두니 이제 1월 1일에도 걱정 없이 돌아갑니다.
{: .prompt-info }
