# M0-MODEL 프로젝트 모델 코어

역할: **project-model** — 먼저 `AGENTS.md`, `team/roles/project-model.md`, `docs/architecture/ADR-0001-tech-stack.md`를 읽는다.

## 목표
빈 프로젝트를 만들고, 트랙과 오디오 리전을 추가하고, undo하고, 저장·불러오기 할 수 있는 모델.

## 할 일
1. M0-ARCH의 `src/model/include` 인터페이스 구현: Project, Track(오디오/악기), Region(오디오), TempoMap(고정 템포+박자), 식별자, 변경 알림.
2. undo 스택과 명령: 트랙 추가/삭제/이름·색 변경, 리전 추가/이동/삭제.
3. 직렬화(ADR-0004 포맷) 저장/불러오기, 버전 필드.
4. 엔진용 불변 스냅샷 생성.

## 범위
`src/model/**`(include 제외 — 변경 필요 시 `ask`). Linux 헤드리스에서 빌드·테스트 가능해야 한다.

## 완료 증거
- 명령별 실행→undo→redo 동일성 테스트, 저장→불러오기 왕복 동일성 테스트 통과 출력.

## 보고 (worker_done)
변경 요약 / 브랜치명 / `scripts/build.sh` 출력 요약(해당 시) / 충족한 완료 증거 / 남은 문제·사용자 확인 필요 사항.
