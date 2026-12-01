# M0-DESIGN 디자인 시스템

역할: **ui-shell** — 먼저 `AGENTS.md`, `team/roles/ui-shell.md`, `docs/architecture/ADR-0001-tech-stack.md`를 읽는다.

## 목표
모든 화면이 공유할 자체 디자인 시스템. 기준 제품의 그래픽을 따라 하지 않는 독자적 시각 언어.

## 할 일
1. `docs/architecture/design-system.md`: 색 토큰(다크 우선, 트랙 색 팔레트), 타이포 스케일, 간격, 모서리, 상태(hover/active/disabled/focus) 규칙.
2. `src/ui/design/`: 토큰 헤더, LookAndFeel, 공통 컨트롤 — 버튼/토글, 로터리 노브, 페이더, 레벨 미터, 텍스트·수치 필드, 메뉴, 분할 패널.
3. 아이콘은 자체 제작 벡터(코드 또는 SVG). 외부 아이콘 세트를 쓰려면 라이선스를 third-party.md 등록 요청.
4. 컨트롤 갤러리 화면(개발용 창)과 컴포넌트 스냅샷 테스트.

## 범위
`src/ui/design/**`, `docs/architecture/design-system.md`(이 문서만 예외적으로 ui-shell이 작성).

## 완료 증거
- 갤러리 창 스크린샷을 `docs/architecture/assets/`에 첨부, 스냅샷 테스트 통과 출력.

## 보고 (worker_done)
변경 요약 / 브랜치명 / `scripts/build.sh` 출력 요약(해당 시) / 충족한 완료 증거 / 남은 문제·사용자 확인 필요 사항.
