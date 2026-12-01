# 멀티 에이전트 팀 설계 (Orca)

Orca(stablyai/orca)의 **orchestration** 기능 위에 구성한 개발팀 설계서.
Orca에서 한 에이전트가 **coordinator**가 되어 Run과 Task DAG를 만들고, 각 Task를 역할별 **worker**
에이전트에게 배정한다. worker는 각자 독립된 git worktree(Orca 좌측 사이드바에 하나씩 표시)에서 일하고
`worker_done`으로 보고한다. 사용자는 Orca 화면에서 worker별 채팅·터미널·diff를 실시간으로 본다.

## 1. 조직도

```
                         사용자 (승인·방향 결정)
                                  │
                           ┌──────┴──────┐
                           │ coordinator │  Run / Task DAG / 병합 순서 / 게이트
                           └──────┬──────┘
     ┌──────────────┬─────────────┼───────────────┬──────────────┐
  기획·설계        코어           사운드            UI            품질·출시
 ┌───────────┐ ┌─────────────┐ ┌─────────────┐ ┌────────────┐ ┌───────────────┐
 │ product-  │ │ project-    │ │ dsp-effects │ │ ui-shell   │ │ qa-parity     │
 │ analyst   │ │ model       │ │ instruments │ │ ui-editors │ │ build-release │
 │ architect │ │ audio-engine│ │             │ │            │ │ reviewer      │
 │           │ │ midi-seq.   │ │             │ │            │ │ (Codex 교차)  │
 │           │ │ plugin-host │ │             │ │            │ │               │
 └───────────┘ └─────────────┘ └─────────────┘ └────────────┘ └───────────────┘
```

역할 14개(coordinator 1 + worker 역할 13). 동시에 실행하는 worker는 **최대 4개**(Orca 권장치)이며 나머지는 DAG 순서대로 시작한다.

## 2. 역할

| 역할 | 책임 | 산출물 | 에이전트 |
|---|---|---|---|
| coordinator | 마일스톤을 Task DAG로 분해, worker 시작, 질문 응답, 병합 순서 결정, 사용자 보고 | `team/runs/<m>/` | claude |
| product-analyst | 기준 제품 기능을 클린룸 방식으로 분석해 사양과 매트릭스 작성 | `docs/spec`, `docs/parity` | claude |
| architect | 모듈 경계, 스레딩 모델, 공개 인터페이스, ADR | `docs/architecture`, `include/` | claude |
| project-model | 프로젝트·트랙·리전·템포맵 모델, undo, 직렬화 | `src/model` | claude |
| audio-engine | 실시간 그래프, 트랜스포트, 장치 I/O, 녹음, 바운스, 지연 보상 | `src/engine` | claude |
| midi-sequencing | MIDI I/O, 시퀀싱, 퀀타이즈, 패턴, MIDI FX | `src/midi` | claude |
| plugin-host | AU/VST3 스캔·호스팅·상태 저장·플러그인 창 | `src/pluginhost` | claude |
| dsp-effects | 기본 이펙트, 타임스트레치·피치, 분석 DSP | `src/dsp` | claude |
| instruments | 샘플러·신시사이저·드럼 머신 | `src/instruments` | claude |
| ui-shell | 메인 윈도우, 컨트롤 바, 트랙 영역, 인스펙터, 브라우저, 디자인 시스템 | `src/ui/shell`, `src/ui/design`, `src/app` | claude |
| ui-editors | 믹서, 피아노 롤, 오디오 에디터, 스텝 시퀀서, 악보, 오토메이션 | `src/ui/editors`, `src/ui/mixer` | claude |
| qa-parity | 테스트 하니스, 골든 오디오·UI 스냅샷, 매트릭스 `검증됨` 판정 | `tests`, `tools/testing` | claude |
| build-release | CMake, CI, 패키징·서명·공증 | `cmake`, `scripts`, `.github` | claude |
| reviewer | 병합 전 교차 리뷰(구현자와 다른 모델) | 리뷰 보고 | codex (미설치 시 claude) |

역할별 상세 지침: `team/roles/<role>.md`. 소유 경로: `AGENTS.md` 3절.

## 3. 작업 흐름 (기능 1건의 수명)

```
매트릭스 항목 ──▶ ①사양(product-analyst) ──▶ ②인터페이스 합의(architect, 필요 시)
      ──▶ ③구현(담당 역할, 자기 worktree) ──▶ ④리뷰(reviewer) ──▶ ⑤검증(qa-parity)
      ──▶ ⑥병합(coordinator가 main에 순서대로) ──▶ 매트릭스 `검증됨`
```

- ③의 Task는 ①(그리고 필요하면 ②)에 `--deps`로 의존한다. Orca가 선행 Task 완료 시 coordinator를 깨운다.
- ④에서 문제가 나오면 coordinator가 같은 worker에게 `send`로 수정 요청(새 Task를 만들지 않는다).
- ⑥ 병합 충돌은 coordinator가 해결하지 않고, 충돌 영역 소유 역할에게 리베이스를 요청한다.
- **결정 게이트**(사용자 승인이 필요한 지점): 기술 스택·라이선스(ADR), 공개 인터페이스의 호환성 파괴 변경,
  제3자 의존성 추가, 마일스톤 종료 판정. coordinator는 여기서 멈추고 사용자에게 묻는다.

## 4. 마일스톤

| | 목표 | 종료 기준 |
|---|---|---|
| **M0 기반** | 아키텍처·빌드·테스트 하니스·매트릭스 세분화, 빈 프로젝트가 열리고 소리가 나는 앱 | `team/runs/m0/tasks.yaml`의 9개 Task 완료, CI 녹색 |
| M1 편곡 코어 | PRJ, TRN, TRK, RGN, KEY 일부 | 오디오 파일을 트랙에 놓고 편집·재생·저장·불러오기 |
| M2 녹음·믹싱 | REC, MIX, RTE, AUT, PLG, EXP(바운스) | 멀티트랙 녹음 → 플러그인 믹스 → 바운스 |
| M3 MIDI·편집기 | PNO, MID, STP, AED, TMP, FXS 1차 | 가상 악기 시퀀싱과 오디오 정밀 편집 |
| M4 사운드 | FLX, INS 1차, LIB | 기본 악기·패치 라이브러리, 타임/피치 보정 |
| M5 확장 | CLP, SCR, SMC, FXS·INS 완성, EXP 완성 | 클립 런처, 악보, 컨트롤러 매핑 |
| M6 고급 | DRM, SUR, VID, AIA, ENV, RMT | 매트릭스 전 영역 `검증됨` |

M1 이후의 Task DAG는 미리 만들지 않는다. 각 마일스톤 시작 시 coordinator가 그 시점의 매트릭스에서
`team/runs/<m>/tasks.yaml`을 생성하고 사용자 승인을 받은 뒤 시작한다(`team/coordinator.md` 4절).

## 5. 규모에 대한 현실적 전제

기준 제품은 30년 이상 누적 개발된 소프트웨어다. "100% 동등"은 단일 Run의 결과가 아니라 매트릭스가
수렴해 가는 방향이며, 마일스톤마다 `검증됨` 비율로 진척을 보고한다. 외부 라이선스가 걸린 콘텐츠
(사운드 라이브러리, 루프, 임펄스 응답)는 복제하지 않고 자체 제작하거나 라이선스가 허용하는 소스로 대체한다.

## 6. Orca에서 시작하는 법

`team/coordinator.md` 1절 참조.
