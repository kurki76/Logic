#!/usr/bin/env bash
# 새 worktree 준비. 실패해도 에이전트 시작을 막지 않도록 항상 0으로 끝낸다.
set -u
cd "$(dirname "$0")/.."
mkdir -p .cache
if [ -f CMakeLists.txt ]; then
  if command -v cmake >/dev/null 2>&1; then
    cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug \
      -DFETCHCONTENT_BASE_DIR="$PWD/.cache/fetchcontent" \
      || echo "[setup] cmake configure 실패 - build-release 담당에게 보고"
  else
    echo "[setup] cmake 없음: brew install cmake ninja"
  fi
else
  echo "[setup] CMakeLists.txt 아직 없음 (M0-BUILD 태스크가 생성)"
fi
exit 0
