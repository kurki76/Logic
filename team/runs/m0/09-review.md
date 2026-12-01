# M0-REVIEW 통합 리뷰

역할: **reviewer** — 먼저 `AGENTS.md`, `team/roles/reviewer.md`, `docs/architecture/ADR-0001-tech-stack.md`를 읽는다.

## 목표
M0 전체가 병합된 `main`을 독립적으로 검토해 마일스톤 종료 판정의 근거를 만든다.

## 할 일
1. `main`에서 `scripts/setup.sh && scripts/build.sh` 실행.
2. 역할 문서의 확인 순서대로 전 모듈 검토. 특히 오디오 스레드 규칙, 모듈 의존 방향(역방향 include grep), 소유 영역 위반(커밋별 변경 경로 대조).
3. 클린룸 점검: 저장소 전체에서 Apple 상표·고유 기능명·외부 자산 유입 여부.
4. `team/runs/m0/tasks.yaml`의 각 Task 완료 증거가 실제로 재현되는지 표로 정리.

## 범위
읽기·실행만. 수정 금지.

## 완료 증거
- Task별 재현 결과 표와 차단/권고 목록. 차단 0건이면 "M0 종료 가능" 명시.

## 보고 (worker_done)
변경 요약 / 브랜치명 / `scripts/build.sh` 출력 요약(해당 시) / 충족한 완료 증거 / 남은 문제·사용자 확인 필요 사항.
