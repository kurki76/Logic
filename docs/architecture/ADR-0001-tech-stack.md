# ADR-0001 기술 스택

- 상태: **제안됨** (사용자 승인 전. M0-ARCH 태스크에서 architect가 검토·보완)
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

## 사용자 확인이 필요한 사항

1. **JUCE 라이선스**: AGPLv3(소스 공개) 또는 상용 라이선스 중 선택해야 한다. 비공개 상용 배포라면 상용 라이선스가 필요하다.
2. **대안**: GUI를 Qt 6(QML)로, 엔진만 JUCE 모듈로 구성하는 방안. Qt 경험을 살리고 싶다면 이 문서의 GUI 행만 바꾸면 되고
   팀 구조(`ui-shell`, `ui-editors`)는 그대로 유지된다.

## 결과

- 모듈 경계는 `src/<module>/include`의 공개 헤더로 고정하고 architect가 소유한다.
- 플러그인 포맷은 AU, VST3를 호스팅한다(AAX 제외).
