# M0-BUILD 빌드 시스템과 CI

역할: **build-release** — 먼저 `AGENTS.md`, `team/roles/build-release.md`, `docs/architecture/ADR-0001-tech-stack.md`를 읽는다.

## 목표
어느 worktree에서나 `scripts/setup.sh && scripts/build.sh`로 빌드·테스트가 되는 CMake 프로젝트.

## 할 일
1. 최상위 `CMakeLists.txt`는 architect 소유이므로 내용 초안을 만들어 이 Task에서 함께 커밋하되 보고에 명시한다.
2. 모듈별 정적 라이브러리 타깃(`cadenza_model`, `_engine`, `_midi`, `_pluginhost`, `_dsp`, `_instruments`, `_ui`)과
   앱 타깃 `Cadenza`. M0-ARCH의 `include/` 구조를 그대로 사용. 아직 구현이 없는 모듈은 자리표시 소스 1개.
3. JUCE, Catch2를 FetchContent로(캐시 `.cache/fetchcontent`). `CADENZA_HEADLESS=ON`이면 JUCE GUI/앱 타깃 없이 코어+테스트만.
4. `tests/` 하위에 Catch2 실행 파일과 ctest 등록, 샘플 테스트 1개.
5. `.github/workflows/ci.yml`: macOS 전체 빌드+테스트, Linux 헤드리스. 경고=오류, ASan/UBSan 잡 1개.
6. `scripts/setup.sh`, `scripts/build.sh`를 실제 프로젝트에 맞게 갱신.
7. CI에 라이선스 점검 잡: SPDX 헤더(`AGPL-3.0-or-later`)가 없는 소스 파일이 있으면 실패.

## 완료 증거
- `scripts/build.sh` 전체 출력(빌드 성공, ctest 통과).
- 앱 타깃이 실행되어 빈 창이 뜬다(macOS). 헤드리스 구성도 빌드된다.

## 보고 (worker_done)
변경 요약 / 브랜치명 / `scripts/build.sh` 출력 요약(해당 시) / 충족한 완료 증거 / 남은 문제·사용자 확인 필요 사항.
