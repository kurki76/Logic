# ADR-0001 기술 스택

- 상태: **승인됨** (2026-12-01 사용자 결정: JUCE를 AGPLv3로 사용, 프로젝트 전체를 AGPL-3.0으로 공개)
- 날짜: 2026-12-01

## 결정

| 항목 | 선택 | 이유 |
|---|---|---|
| 언어 | C++20 | 실시간 오디오의 사실상 표준, AU/VST3 SDK가 C++ |
| 빌드 | CMake + Ninja, 의존성은 FetchContent | 에이전트마다 worktree가 달라도 한 명령으로 재현 |
| 프레임워크 | JUCE 8 | 오디오 장치 I/O, AU/VST3 호스팅, MIDI, GUI를 한 프레임워크로 해결 |
| GUI | JUCE Component + 자체 디자인 시스템(`src/ui/design`) | 고밀도 커스텀 드로잉(타임라인, 피아노 롤, 미터)에 적합 |
| 테스트 | Catch2 + 골든 오디오 비교 도구 + UI 스냅샷 | 동등성 매트릭스의 `검증` 근거 |
| 대상 | macOS 13+ (Apple Silicon/Intel). 코어 모듈은 Linux에서도 헤드리스 빌드 | CI 비용 절감 |

## 라이선스 (확정)

- 프로젝트 라이선스: **GNU AGPL-3.0-or-later** (`LICENSE`). JUCE 8을 AGPLv3 조건으로 사용한다.
- 모든 소스 파일 첫 줄에 `// SPDX-License-Identifier: AGPL-3.0-or-later`.
- 의존성은 AGPLv3와 양립하는 라이선스만 허용한다(MIT, BSD, Apache-2.0, zlib, BSL-1.0, LGPL, GPLv3 등).
  GPLv2-only, 비상업 한정(CC-NC), 소스 비공개 조건의 SDK·바이너리는 금지. 판단이 서지 않으면 사용자 결정 게이트.
- 플러그인 SDK: VST3 SDK와 Audio Unit API는 JUCE가 제공하는 경로로만 사용하고, SDK 라이선스를
  `third-party.md`에 기록한다. 호스팅되는 제3자 플러그인은 별도 프로그램으로 취급하며 번들하지 않는다.
- 자체 제작 콘텐츠(샘플, 프리셋, 아이콘)도 저장소에 넣는 이상 AGPL 또는 이와 양립하는 공개 라이선스로 둔다.
- 배포물(앱 번들)의 정보 창에 라이선스 고지와 소스 저장소 주소를 표시한다.

## 미결 (기본값으로 진행)

- GUI는 JUCE Component로 진행한다. Qt 6(QML)로 바꾸려면 이 문서의 GUI 행을 고치는 ADR 개정이 필요하다.

## 결과

- 모듈 경계는 `src/<module>/include`의 공개 헤더로 고정하고 architect가 소유한다.
- 플러그인 포맷은 AU, VST3를 호스팅한다(AAX 제외 — SDK 조건이 AGPL과 양립하지 않음).
