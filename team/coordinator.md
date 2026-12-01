# Coordinator 플레이북

## 1. 사용자가 시작하는 법

사전 준비(macOS): Orca 설치(`brew install --cask stablyai/orca/orca`), Claude Code CLI 로그인,
(선택) Codex CLI, Xcode Command Line Tools, `brew install cmake ninja`.

1. 저장소를 내려받는다.

   ```bash
   git clone https://github.com/kurki76/Logic.git
   ```

2. Orca 앱을 실행해 둔 상태에서 시작 스크립트를 돌린다. 도구 점검, GitHub `main` 생성(없을 때),
   Orca 프로젝트 등록, coordinator workspace 생성과 에이전트 시작까지 한 번에 한다.

   ```bash
   cd Logic && bash scripts/orca-start.sh m0
   ```

3. Orca 사이드바에 `coordinator-m0` workspace가 생기고, 이어서 worker workspace가 하나씩 생긴다.
   각 workspace에서 에이전트의 채팅·터미널·diff를 볼 수 있고, coordinator 채팅에 Task별 보고가 올라온다.

스크립트가 실패하면 출력된 안내대로 Orca에서 직접 workspace를 만들고 같은 프롬프트를 입력한다.

## 2. Coordinator 규칙

- 먼저 `AGENTS.md`, `docs/team/TEAM.md`를 읽고, Orca의 orchestration 가이드(`ORCA skills get orchestration`)와
  참조 `references/coordinator-loop.md`, `references/parallel-start.md`를 불러온다. CLI 사용법은 그 가이드가 기준이다.
- 제품 코드를 직접 쓰지 않는다. 분해·배정·응답·병합 순서 결정만 한다.
- 동시 실행 worker는 최대 4개. 폴링하지 않는다. worker를 시작한 뒤 턴을 끝내면 Orca가 깨운다.
- worker의 `question`은 사양·AGENTS.md·ADR에서 답이 나오면 직접 `reply`하고, 그렇지 않으면 사용자에게 묻는다.
- 실패 보고를 완료로 처리하지 않는다. 수정은 같은 worker에게 `send`로 보낸다.

## 3. Run 실행 절차

`<m>`은 마일스톤 디렉터리(처음에는 `m0`).

1. `team/runs/<m>/tasks.yaml`을 읽는다.
2. Run 생성:
   `ORCA orchestration run-create --environment local --objective "<tasks.yaml의 objective>"`
3. `tasks.yaml`의 순서대로 Task 생성. `deps`의 key를 앞서 받은 task id로 바꿔 넣는다.
   `ORCA orchestration task-create --environment local --spec-file team/runs/<m>/<spec> --task-title "<title>" --deps '["<task_id>", ...]'`
   key → task id 대응표를 `team/runs/<m>/STATUS.md`에 기록한다.
4. 깨어날 때마다 `ORCA orchestration task-list --environment local --ready --brief`로 준비된 Task를 확인하고 시작한다.
   `ORCA orchestration worker-start --environment local --task <task_id> --worktree new-child --name <worktree> --agent <agent>`
   - `new-child` worktree는 통합 브랜치에서 갈라지므로, 선행 Task를 병합한 뒤에 후속 worker를 시작해야 그 결과를 본다.
   - 여러 개를 동시에 시작할 때는 `parallel-start.md`의 한 셸 명령 형식을 쓴다.
   - `agent: codex`인데 Codex CLI가 없으면 `claude`로 대체하고 STATUS.md에 적는다.
5. `worker_done`을 받으면:
   - 보고의 브랜치를 확인하고, 해당 Task가 `review: true`면 리뷰 Task가 풀릴 때까지 병합하지 않는다.
   - 병합은 `tasks.yaml` 순서를 따른다. **coordinator workspace의 브랜치가 통합 브랜치**다(`main`은 다른
     checkout이 점유할 수 있으므로 직접 checkout하지 않는다). 여기에 `git merge --no-ff <branch>` 후 `scripts/build.sh`.
     빌드가 깨지면 병합을 되돌리지 말고 원인 영역의 worker에게 수정을 요청한다.
   - 빌드가 통과하면 즉시 `git push origin HEAD:main`(fast-forward만. 거부되면 `origin/main`을 먼저 병합). GitHub의 `main`이 항상 최신 통합본이어야 한다
     (사용자가 어디서든 내려받아 쓰는 기준). worker 브랜치가 `origin`에 없으면 병합 전에 푸시를 요청한다.
   - 마일스톤 종료가 승인되면 `git tag m<N> && git push origin m<N>`으로 내려받을 지점을 고정한다.
   - `STATUS.md`의 해당 행을 갱신한다(상태, 브랜치, 증거 요약, 남은 문제).
6. 모든 Task가 정리되면 사용자에게 Task별 결과·증거·미해결 문제와 매트릭스 집계 변화를 보고하고,
   마일스톤 종료 여부를 **사용자에게 묻는다**(결정 게이트).

## 4. 다음 마일스톤의 DAG 만들기

1. `docs/parity/parity-matrix.md`에서 해당 마일스톤 영역의 `사양완료` 미만 항목 → product-analyst 사양 Task.
2. 사양이 있는 항목을 소유 역할별로 묶어 구현 Task를 만든다. 한 Task는 한 역할·한 worktree,
   하루 안에 끝날 크기(매트릭스 항목 3~8개)로 자른다.
3. 공개 인터페이스 변경이 필요한 묶음 앞에는 architect Task를 둔다.
4. 구현 Task마다 reviewer Task, 영역마다 qa-parity 검증 Task를 뒤에 둔다.
5. `team/runs/<m>/tasks.yaml`과 spec 파일을 커밋하고, 사용자 승인 후 3절을 실행한다.

## 5. Task spec 작성 규칙

각 spec은 그 파일만 읽고 일할 수 있어야 한다: 역할, 먼저 읽을 문서, 목표, 범위(수정 가능 경로),
하지 말 것, 완료 증거(실행할 명령과 기대 결과), 보고 형식. `team/runs/m0/*.md`를 본으로 삼는다.
