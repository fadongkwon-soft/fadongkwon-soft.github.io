---
title: "Google Play 반복 반려와 정책 센터 '화면 시차' 함정"
description: "Korea Forest Map - Stamps가 '모든 출처가 나열되지 않음' 사유로 반복 반려된 en-US 설명 문구 원인을 바로잡고, 이미 재제출했는데도 Play Console 정책 상태 페이지에 예전 위반 화면이 남아 보이는 시차 구조를 정리했습니다."
date: 2026-12-04 01:10:00 +0900
categories: [Devlog, Platform]
tags: [구글플레이, 앱심사, 정책, 공공데이터, 1인개발자, 개발일지]
pin: false
image:
  path: /assets/img/20261204_play-rejection-and-policy-center-lag/cover.png
  alt: Google Play 반복 반려와 정책 센터 화면 시차 요약 커버
alt_url: /posts/play-rejection-and-policy-center-lag/
---

11월 말, `Korea Forest Map - Stamps`(`com.fadongkwon.forest_map`)가 Google Play 심사에서 연달아 반려됐습니다. 출처 URL 5개가 모두 HTTP `200`으로 정상 접속되는데도 *"두 개 이상의 출처가 사용된 것처럼 보이나, 모든 출처가 나열되지 않음"*이라는 사유가 계속 떴고, 심지어 수정을 제출한 뒤에도 정책 센터 화면에는 옛날 오류가 그대로 남아 있어 한 번 더 헷갈렸던 과정을 정리합니다.

## 1. URL이 멀쩡한데도 반려된 이유: `en-US` 문구의 함정

원인은 링크가 아니라 [play-listings.json](file:///d:/Workspace/apps-in-toss-games/store-assets/forest-map/play-listings.json)의 **`자세한 설명 (en-US)` 문구 자체**였습니다.

1. **`local governments` 복수 표현:** 영문 설명 안에 *"which compiles local government records..."*, *"contains 186 records from South Korean local governments"* 같은 문장이 들어 있었습니다. 영문만 훑어보는 심사원 입장에서는 **"한국의 여러 지자체에서 데이터를 가져오는데, 지자체 URL 출처는 하나도 안 적었다"**고 읽힐 수밖에 없었습니다.
2. **출처 제목 복수형 + 참고 기관 URL 혼재:** 실제 사용한 데이터셋은 공공데이터포털(`data.go.kr`) 표준데이터셋 **단 1개(ID `15013111`)**인데, 출처 제목을 복수형(`Official Data Sources`)으로 쓰고 행안부(`mois.go.kr`)·산림청(`english.forest.go.kr`) URL까지 5개를 나열하니 오히려 "여러 기관에서 모으는 앱인데 일부 출처가 빠졌다"는 오해를 키웠습니다.
3. **기타 연상 표현:** `managing agencies`, `each forest's official reservation channel` 같은 표현도 별도 외부 출처가 있는 것처럼 읽혔습니다.

그래서 `local governments` 등 내부 수집 경위 표현을 전부 걷어내고, **단일 표준 데이터셋(`15013111`)만 사용하며 다른 정부·제3자 출처는 쓰지 않는다**고 명확히 고쳤습니다.

## 2. '거부됨' 상태에서의 API 커밋과 게시 개요 직접 제출

수정된 등록정보를 Play Developer API로 커밋(`06274339150401088534`)할 때 한 가지 제약이 걸렸습니다.

- 앱이 이미 **거부됨(Rejected)** 상태일 때는 API의 자동 검토 제출(`changesNotSentForReview=false`)이 Google Play 측에서 차단됩니다.
- 따라서 `--no-review` 옵션으로 등록정보만 커밋한 뒤, Play Console의 **게시 개요(Publishing overview)** 화면에서 **"검토를 위해 변경사항 제출"** 버튼을 직접 눌러 13개 변경사항을 재심사로 넘겼습니다.

## 3. 수정했는데도 정책 센터에 옛날 문제가 보이는 이유

11월 26일 밤에 이미 수정을 제출했는데, 다음 날 오전 정책 센터 링크를 다시 열어보니 기존 위반 내역과 이전 `en-US` 스냅샷이 그대로 떠 있었습니다. 깜짝 놀라 확인해 보니 이건 **Play Console 정책 상태 페이지의 기본 동작** 때문이었습니다.

- 화면 상단에 `업데이트 검토 중`(*"앱 업데이트를 제출하셨습니다. 검토가 끝나면 이 페이지가 업데이트됩니다."*) 배너가 떠 있는 동안에는, **재제출한 업데이트가 심사를 완전히 통과하기 전까지 최초 거부 당시의 위반 스냅샷을 그대로 유지**합니다.

> 공공데이터 앱 심사에서는 "친절하게 데이터 수집 배경까지 영문으로 적어주는 것"이 오히려 **다중 출처 누락 오독**으로 돌아올 수 있습니다. 출처가 단일 표준데이터셋 하나라면, 문구와 링크도 철저히 그 단일 출처만 가리키도록 단순화하는 편이 안전합니다.
{: .prompt-info }
