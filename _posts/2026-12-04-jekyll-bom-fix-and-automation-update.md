---
title: "Jekyll 빌드 실패(영문 태그 누락·UTF-8 BOM) 디버깅과 야간 자동화 확장"
description: "신작 3종 글 게시 직후 GitHub Actions Build and Deploy가 깨진 원인(영문 태그 누락과 UTF-8 BOM)을 해결한 과정과, 기존 야간 에이전트 3종에 이어 TikTok 자동화까지 확장 중인 운영 현황을 정리합니다."
date: 2026-12-04 01:20:00 +0900
categories: [Devlog, Engineering]
tags: [지킬, 깃허브페이지, 자동화, 디버깅, 워크플로우, 1인개발자, 개발일지]
pin: false
image:
  path: /assets/img/20261204_jekyll-bom-fix-and-automation-update/cover.png
  alt: Jekyll 빌드 실패(BOM) 디버깅과 야간 자동화 확장 요약 커버
alt_url: /posts/jekyll-bom-fix-and-automation-update/
---

블로그와 운영 자동화가 커질수록 자잘한 인코딩·구조 실수 하나가 배포 파이프라인을 멈추곤 합니다. 지난 글([매일 밤 혼자 일하는 에이전트 3개](/ko/posts/midnight-automation-agents/)) 이후 겪은 Jekyll 빌드 장애 디버깅과 야간 자동화 근황을 짧게 기록합니다.

## 1. GitHub Actions `Build and Deploy` 실패 디버깅 (2연타)

11월 26일 밤, 신작 앱 3종 소개글을 올린 커밋(`16ddfdd`) 직후 GitHub Actions에서 `Build and Deploy` 실패 메일이 날아왔습니다. 원인은 딱 두 단계로 좁혀졌습니다.

| Run ID | 커밋 | 결과 | 원인 및 조치 |
|---|---|---|---|
| `45818751553` | `16ddfdd` | **failure** | 신작 3종 글에서 새로 쓴 영문 태그 7종에 대응하는 `tags/<slug>/index.md` 페이지 누락 |
| `45819335254` | `7d1375f` | cancelled | 영문 태그 페이지 7종 추가 |
| `45819381808` | `40ce233` | **success** | 태그 페이지 7종의 **UTF-8 BOM 제거** → 빌드·배포 정상 복구 |

Windows 환경(PowerShell 등)에서 파일을 생성할 때 **UTF-8 BOM**이 앞머리에 붙으면, Jekyll이 front matter의 `---`를 인식하지 못해 문서를 통째로 깨뜨리거나 `htmlproofer` 링크 검증에서 떨어집니다. 우리 저장소의 [i18n_structcheck.py](file:///d:/Workspace/Github/fadongkwon-soft.github.io/tools/i18n_structcheck.py)가 front matter와 BOM을 검사하는 이유를 몸소 다시 확인한 셈입니다.

## 2. 야간 예약 자동화 3종 운영 현황과 TikTok 확장

기존에 돌리던 야간 예약 에이전트 3종은 12월 들어서도 매일 무인 실행으로 굴러가고 있습니다.

- **`daily-threads-posts`:** 수익 상위 앱 중 Threads(`@fadongkwon.soft`)에 아직 올리지 않은 앱을 매일 5개씩 골라 영상·이미지와 함께 자동 게시 (`threads_picker.py`, `threads_post.py`).
- **`daily-toss-reviews`:** 앱인토스 콘솔 전 앱의 별점·후기를 매일 수집해 `revenue-ledger` 후기 장부와 대시보드를 자동 갱신.
- **`gsc-daily-index-requests`:** `fadongkwon.com`의 미색인 URL 대기열을 Search Console 일일 한도까지 매일 이어서 색인 요청.

여기에 더해 `D:\Workspace\antigravity-automations`에는 12월 2일 기준 **`tiktok_picker.py`**와 **`tiktok_post.py`**도 추가해, Threads뿐 아니라 숏폼 채널 배포까지 같은 구조로 확장할 준비를 마쳤습니다.

> Windows에서 Jekyll 정적 사이트를 다룰 때는 **반드시 UTF-8 (Without BOM)**을 지켜야 하고, 새 영문 태그를 쓸 때는 `tags/<slug>/index.md` 짝을 함께 챙겨야 CI가 한 번에 통과합니다.
{: .prompt-info }
