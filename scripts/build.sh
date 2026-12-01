#!/usr/bin/env bash
# 모든 에이전트가 쓰는 단일 빌드/테스트 진입점.
#   scripts/build.sh            빌드 + 테스트
#   scripts/build.sh --status   현재 상태만 출력
set -u
cd "$(dirname "$0")/.."
if [ "${1:-}" = "--status" ]; then
  [ -f CMakeLists.txt ] && echo "CMake 프로젝트 있음" || echo "CMake 프로젝트 아직 없음"
  [ -d build ] && echo "build/ 구성됨" || echo "build/ 미구성 (scripts/setup.sh 실행)"
  exit 0
fi
[ -f CMakeLists.txt ] || { echo "CMakeLists.txt 없음"; exit 1; }
[ -d build ] || bash scripts/setup.sh
cmake --build build --parallel || exit 1
ctest --test-dir build --output-on-failure
