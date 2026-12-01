# M0-SPEC 매트릭스 세분화와 M1 사양

역할: **product-analyst** — 먼저 `AGENTS.md`, `team/roles/product-analyst.md`, `docs/architecture/ADR-0001-tech-stack.md`를 읽는다.

## 목표
1단계 시드인 `docs/parity/parity-matrix.md`를 검증 가능한 2단계 항목으로 세분화하고, M1 영역의 사양을 쓴다.

## 할 일
1. 매트릭스의 모든 영역에 대해 `docs/parity/<ID>.md`를 만들어 2단계 항목(ID, 한 문장 설명, 담당, 상태)을 나열한다.
   M1 영역(PRJ, TRN, TRK, RGN)은 빠짐없이, 나머지 영역은 주요 기능 수준으로.
2. `parity-matrix.md`의 `항목 수` 열을 채운다.
3. M1 사양: `docs/spec/PRJ/`, `TRN/`, `TRK/`, `RGN/`에 역할 문서의 형식대로 작성. 수용 기준 포함.
4. 관찰이 필요한 값은 `docs/spec/OPEN-QUESTIONS.md`에 모은다.

## 범위
`docs/spec/**`, `docs/parity/**`만. AGENTS.md 2절(클린룸)을 엄수한다.

## 완료 증거
- 영역 파일 29개 존재, M1 4개 영역의 모든 항목이 `사양완료`이고 대응 사양 절로 링크된다.
- 사양·매트릭스 본문에 Apple 고유 기능 브랜드명이 우리 기능의 이름으로 쓰이지 않았다(직접 grep해 결과 첨부).

## 보고 (worker_done)
변경 요약 / 브랜치명 / `scripts/build.sh` 출력 요약(해당 시) / 충족한 완료 증거 / 남은 문제·사용자 확인 필요 사항.
