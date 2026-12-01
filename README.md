# Cadenza (작업 코드명)

macOS용 전문가급 DAW. Orca 위의 멀티 에이전트 팀이 개발한다.

## 내려받아 빌드하기

```bash
git clone https://github.com/kurki76/Logic.git
```

```bash
cd Logic && bash scripts/setup.sh && bash scripts/build.sh
```

필요 도구(macOS): Xcode Command Line Tools, `brew install cmake ninja`.
`main` 브랜치가 항상 최신 통합본이며, 마일스톤 완료 지점은 태그 `m0`, `m1`, … 로 고정된다.
(빌드 가능한 소스는 M0-BUILD 태스크가 끝난 뒤부터 존재한다.)

## 라이선스

GNU AGPL-3.0-or-later (`LICENSE`). 누구나 내려받아 사용·수정·재배포할 수 있으며, 수정본을 배포하거나
네트워크 서비스로 제공할 때는 같은 라이선스로 소스를 공개해야 한다. JUCE는 AGPLv3 조건으로 사용한다.

## 문서

| 문서 | 내용 |
|---|---|
| `AGENTS.md` | 팀 헌장: 목표, 클린룸 규칙, 소유 영역, 작업 방식 |
| `docs/team/TEAM.md` | 멀티 에이전트 팀 설계, 작업 흐름, 마일스톤 |
| `team/coordinator.md` | Orca에서 개발을 시작하는 법(`scripts/orca-start.sh`), coordinator 절차 |
| `team/roles/` | 역할별 지침 |
| `team/runs/m0/` | 첫 마일스톤의 Task DAG와 사양, 진행 현황 |
| `docs/parity/parity-matrix.md` | 기능 동등성 매트릭스(진척의 기준) |
| `docs/architecture/` | ADR과 아키텍처 문서 |
