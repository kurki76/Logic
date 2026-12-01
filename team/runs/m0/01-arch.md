# M0-ARCH 아키텍처 기준선

역할: **architect** — 먼저 `AGENTS.md`, `team/roles/architect.md`, `docs/architecture/ADR-0001-tech-stack.md`를 읽는다.

## 목표
모든 구현 역할이 병렬로 일할 수 있도록 모듈 경계와 공개 인터페이스 골격을 확정한다.

## 할 일
1. ADR-0001(승인됨, AGPL-3.0)을 전제로 한다. 결정 자체는 바꾸지 않고, 기술적 보완이 필요하면 별도 ADR로 제안한다.
2. `docs/architecture/overview.md`: 모듈 구성도, 의존 방향, 스레딩 모델, 모델→엔진 스냅샷 전달, 시간 표현, undo 구조.
3. ADR 작성: 0002 스레딩·실시간 규칙, 0003 시간 표현과 템포맵, 0004 프로젝트 파일 포맷·버전 정책, 0005 플러그인 호스팅·PDC.
4. `src/{model,engine,midi,pluginhost,dsp,instruments}/include/cadenza/<module>/`에 공개 인터페이스 헤더 골격
   (타입·순수 가상 인터페이스·주석만, 구현 없음).
5. `docs/architecture/third-party.md` 초안(JUCE, Catch2, VST3 SDK): 버전, 라이선스, AGPLv3 양립 근거.

## 범위
`docs/architecture/**`, `src/*/include/**`. 구현 파일·CMake 모듈 파일은 만들지 않는다.

## 완료 증거
- 헤더가 단독으로 컴파일된다: 각 헤더에 대해 `c++ -std=c++20 -fsyntax-only -Isrc/<module>/include <header>` 성공 출력.
- overview.md에 M0-MODEL/ENGINE/SHELL이 구현할 인터페이스 이름이 명시돼 있다.

## 보고 (worker_done)
변경 요약 / 브랜치명 / `scripts/build.sh` 출력 요약(해당 시) / 충족한 완료 증거 / 남은 문제·사용자 확인 필요 사항.
