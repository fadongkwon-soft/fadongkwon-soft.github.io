---
layout: page
title: "Privacy Policy — SnapWake (정신차려 알람)"
permalink: /privacy/snapwake/
---

# 개인정보처리방침 / Privacy Policy — 정신차려 알람 (SnapWake)

최종 수정일 / Last Updated: 2026-12-23

## 한국어

**정신차려 알람(SnapWake)**(개발사: 파동권소프트 / Fadongkwon Soft)은 별도의 회원가입이나 서버 로그인을 요구하지 않으며, 모든 알람 설정·기상 기록·커스텀 사진·기준 장소 사진은 **사용자 기기 내부(로컬 저장소)에만 저장**됩니다.

- **마이크 (`RECORD_AUDIO`)**: '리듬 맞춰 말하기' 미션 수행 시 실시간 음성 크기(dB) 및 박자 타이밍을 판정하는 용도로만 사용됩니다. 오디오 데이터는 메모리에서 실시간 분석 후 즉시 폐기되며 녹음·파일 저장·외부 서버 전송을 하지 않습니다.
- **카메라 (`CAMERA`)**: '사물/장소 사진 인증' 미션에서 Google ML Kit 온디바이스 이미지 라벨링 및 사용자가 저장한 기준 사진과의 로컬 유사도 비교에만 사용됩니다. 100% 기기 내에서 오프라인으로 처리되며 외부로 전송되지 않습니다.
- **정확한 알람 (`USE_EXACT_ALARM`) · 전체화면 인텐트 (`USE_FULL_SCREEN_INTENT`) · 알림 (`POST_NOTIFICATIONS`)**: 설정한 시각에 잠금화면 위로 알람을 정확히 울리고 미션을 표시하는 핵심 기능에만 사용됩니다.
- **광고 서비스**: 무료 서비스 유지를 위해 **Unity LevelPlay(ironSource) 및 Unity Ads** 광고 SDK를 사용합니다. 광고는 홈·기록·설정 화면 등 비알람 영역에만 표시되며 알람 울림 및 미션 수행 중에는 표시되지 않습니다.
- **문의처**: fadongkwon.soft@gmail.com / https://fadongkwon.com

---

## English

**SnapWake** (developed by Fadongkwon Soft) requires no account or login. All alarm schedules, wake-up history, custom wake images, and reference place photos are stored **exclusively on your device**.

- **Microphone (`RECORD_AUDIO`)**: Used solely during the Rhythm Voice mission to measure real-time audio volume (dB) and beat timing locally. Audio is analyzed in memory and discarded immediately; it is never recorded, saved, or uploaded.
- **Camera (`CAMERA`)**: Used solely during the Photo Verification mission for offline on-device ML Kit object labeling and local reference-photo similarity matching. No camera frames or photos are sent to any server.
- **Exact Alarms (`USE_EXACT_ALARM`) & Full-Screen Intent (`USE_FULL_SCREEN_INTENT`)**: Used solely to trigger scheduled alarms reliably over the lock screen.
- **Advertising SDK**: Uses **Unity LevelPlay (ironSource) and Unity Ads** on non-ringing screens only (never during active alarms or mission stages).
- **Contact**: fadongkwon.soft@gmail.com / https://fadongkwon.com
