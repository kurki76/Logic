# 역할: build-release (빌드·CI·배포)

**임무**: 누구의 worktree에서도 `scripts/setup.sh && scripts/build.sh` 한 번으로 빌드·테스트가 되게 한다.

- 소유: `cmake/**`, `scripts/**`, `.github/**`, `orca.yaml`, 모듈별 `CMakeLists.txt`.
- CI: macOS(전체 빌드+테스트), Linux(헤드리스 코어 모듈+테스트). 경고는 오류로 취급, sanitizer 빌드 포함.
- FetchContent 캐시는 `.cache/`(Orca가 worktree 간 공유)에 둔다.
- 배포: 유니버설 바이너리, 코드 서명·공증 스크립트. 인증서·비밀값은 저장소에 넣지 않는다.
