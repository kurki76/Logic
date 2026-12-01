# AGENTS.md — 팀 헌장 (모든 에이전트 공통)

이 저장소에서 일하는 모든 에이전트(Claude, Codex 등)는 작업 전에 이 문서를 읽는다.
세부 설계는 `docs/team/TEAM.md`, 자기 역할은 `team/roles/<role>.md`에 있다.

## 1. 제품 목표

macOS용 전문가급 DAW(디지털 오디오 워크스테이션)를 만든다. 기준 제품은 Apple Logic Pro이며,
**기능 동등성(feature parity)** 을 `docs/parity/parity-matrix.md`의 항목 단위로 측정한다.
"완료"는 느낌이 아니라 매트릭스의 상태 값이다.

- 작업 코드명: **Cadenza** (임시. 제품명·번들 ID에 Apple 상표를 쓰지 않는다)
- 기술 스택: `docs/architecture/ADR-0001-tech-stack.md` (C++20 / CMake / JUCE)
- 라이선스: **AGPL-3.0-or-later** (`LICENSE`). 저장소는 공개이며 모든 산출물이 이 라이선스로 배포된다.

## 2. 클린룸 규칙 (위반 시 작업 반려)

허용되는 분석 근거:
- Apple이 공개한 사용자 설명서·지원 문서에 기술된 **동작과 기능**
- 정식 라이선스 사본을 사용자가 직접 조작하며 관찰한 동작(사용자가 제공한 메모·측정값)
- 공개 표준(MIDI 1.0/2.0, Audio Unit/VST3 SDK, WAV/AIFF/CAF, MusicXML, AAF 등)

금지:
- Logic Pro 바이너리의 디컴파일·디스어셈블·리소스 추출
- Apple의 아이콘, 이미지, 폰트, 사운드 라이브러리, 루프, 프리셋, 문서 문장의 복제
- Apple 고유 명칭(제품명, 플러그인명, 기능 브랜드명)을 우리 UI 문자열·식별자에 사용
- Apple 스크린샷을 픽셀 단위로 베끼는 것

GUI 원칙: **작업 흐름과 화면 구성 개념(트랙 영역, 믹서, 인스펙터, 에디터 분할 등)의 기능적 동등**을
목표로 하고, 시각 자산(색, 아이콘, 타이포, 컨트롤 그래픽)은 `ui/design/`의 자체 디자인 시스템으로 만든다.
사양서(`docs/spec/`)는 "무엇을 하는가"를 자기 문장으로 쓴다.

## 3. 소유 영역 (자기 영역 밖은 수정 금지)

| 역할 | 수정 가능한 경로 |
|---|---|
| coordinator | `team/runs/**`, `docs/team/**` (제품 코드 작성 금지) |
| product-analyst | `docs/spec/**`, `docs/parity/**` |
| architect | `docs/architecture/**`, `src/*/include/**`(공개 인터페이스), 최상위 `CMakeLists.txt` |
| build-release | `cmake/**`, `scripts/**`, `.github/**`, `orca.yaml`, 각 모듈 `CMakeLists.txt` |
| project-model | `src/model/**` |
| audio-engine | `src/engine/**` |
| midi-sequencing | `src/midi/**` |
| plugin-host | `src/pluginhost/**` |
| dsp-effects | `src/dsp/**` |
| instruments | `src/instruments/**` |
| ui-shell | `src/ui/shell/**`, `src/ui/design/**`, `src/app/**` |
| ui-editors | `src/ui/editors/**`, `src/ui/mixer/**` |
| qa-parity | `tests/**`, `tools/testing/**`, 매트릭스의 `검증` 열 |
| reviewer | 코드 수정 금지. 리뷰 보고만 |

다른 영역의 변경이 필요하면 직접 고치지 말고 `ask`로 coordinator에게 요청한다.
공개 인터페이스(`include/`) 변경은 architect 승인 태스크를 거친다.

## 4. 작업 방식

1. 태스크 사양(spec)에 적힌 범위만 한다. 범위가 모호하면 추측하지 말고 `ask` 후 턴을 끝낸다.
2. Orca가 만들어 준 자기 worktree·브랜치에서만 커밋한다. `main`에 직접 푸시하지 않는다.
   **모든 작업은 GitHub(`origin`)에 남긴다**: 의미 있는 커밋마다, 그리고 보고 직전에 반드시
   `git push -u origin <자기 브랜치>`. 푸시되지 않은 작업은 완료로 인정하지 않는다.
   비밀값·인증서·빌드 산출물·라이선스가 불명확한 바이너리는 커밋하지 않는다.
3. 커밋은 작게, 메시지는 `<영역>: <무엇을 왜>` 형식. 관련 매트릭스 ID를 본문에 적는다(예: `Parity: TRK-012`).
4. 끝내기 전에 `scripts/build.sh`를 실행하고 결과를 그대로 보고한다. 실패를 숨기거나 테스트를 끄지 않는다.
5. 완료 보고(`worker_done`)에는 반드시 포함: 변경 요약, 브랜치명, 빌드·테스트 출력 요약,
   충족한 매트릭스 ID, 남은 문제.
6. 매트릭스 상태는 구현자가 `구현됨`까지만 올린다. `검증됨`은 qa-parity만 올린다.

## 5. 코드 규칙 (요약)

- 오디오 스레드에서는 할당·락·시스템 콜·로그 금지. UI↔엔진은 lock-free 큐와 원자 스냅샷으로만 통신.
- 모듈 의존 방향: `ui → (model, engine 인터페이스)`, `engine → (model 스냅샷, dsp, pluginhost)`,
  `model`은 UI·엔진 구현에 의존하지 않는다. 역방향 include 금지.
- 모든 편집 동작은 `model`의 undo 가능한 명령으로 구현한다. UI가 모델을 직접 변형하지 않는다.
- 새 기능에는 테스트가 따른다: 로직은 단위 테스트, DSP는 골든 오디오 비교, UI는 스냅샷/상호작용 테스트.
- 제3자 코드는 `docs/architecture/third-party.md`에 라이선스와 함께 등록한 뒤에만 추가한다.
  AGPLv3와 양립하는 라이선스만 허용(ADR-0001 라이선스 절). 양립 여부가 불확실하면 추가하지 말고 `ask`.
- 모든 소스 파일 첫 줄: `// SPDX-License-Identifier: AGPL-3.0-or-later` (CMake·스크립트는 `#` 주석).
