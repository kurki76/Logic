#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later
# Orca에 이 저장소를 등록하고 coordinator 에이전트를 띄워 마일스톤 Run을 시작한다.
#   bash scripts/orca-start.sh [m0]
# Orca 데스크톱 앱이 실행 중이어야 한다. 이후 진행은 Orca 화면에서 본다.
set -u
cd "$(dirname "$0")/.."
M="${1:-m0}"
ORCA="${ORCA:-orca}"
fail=0
need() { command -v "$1" >/dev/null 2>&1 || { echo "[없음] $1 — $2"; fail=1; }; }
need "$ORCA" "Orca 설치: brew install --cask stablyai/orca/orca (설치 후 Orca 설정에서 CLI 활성화)"
need claude  "Claude Code CLI 설치 및 로그인 필요"
need git     "Xcode Command Line Tools: xcode-select --install"
need cmake   "brew install cmake ninja"
command -v codex >/dev/null 2>&1 || echo "[참고] codex 없음 — reviewer는 claude로 대체된다"
[ -f "team/runs/$M/tasks.yaml" ] || { echo "team/runs/$M/tasks.yaml 없음"; fail=1; }
[ "$fail" = 0 ] || exit 1

# GitHub의 main이 통합 기준. 아직 없으면 현재 커밋으로 만든다.
git fetch origin --quiet || true
if ! git ls-remote --exit-code --heads origin main >/dev/null 2>&1; then
  echo "origin/main 없음 → 현재 커밋으로 생성"
  git push origin HEAD:refs/heads/main || { echo "main 푸시 실패"; exit 1; }
  git fetch origin --quiet
fi

"$ORCA" repo add --path "$PWD" --json >/dev/null 2>&1 || true   # 이미 등록돼 있으면 무시

PROMPT="/orchestration
team/coordinator.md를 읽고 coordinator 역할로 ${M} Run을 시작해줘. 이 workspace의 브랜치가 통합 브랜치다."

if "$ORCA" worktree create --name "coordinator-$M" --agent claude --base-branch origin/main \
     --no-parent --activate --prompt "$PROMPT" --json; then
  echo
  echo "coordinator를 시작했다. Orca 사이드바의 'coordinator-$M' workspace에서 진행을 확인한다."
else
  echo
  echo "자동 시작 실패. Orca에서 직접 시작한다:"
  echo "  1) 이 폴더를 프로젝트로 추가하고 origin/main 기준 새 workspace 'coordinator-$M'를 만든다."
  echo "  2) Claude 에이전트를 열고 아래를 입력한다."
  echo "$PROMPT"
  exit 1
fi
