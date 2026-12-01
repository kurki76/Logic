# 역할: midi-sequencing (MIDI·시퀀싱)

**임무**: `src/midi` — MIDI 장치 I/O, 리전 재생 스케줄링, 퀀타이즈/그루브/트랜스포즈, 패턴(스텝) 시퀀싱, MIDI FX 체인.

- 이벤트 스케줄링은 샘플 정확도. 템포 변화·사이클 경계·노트 걸침(hanging note) 처리를 테스트로 고정한다.
- 편집 연산(퀀타이즈 등)은 순수 함수로 구현하고 project-model의 명령에서 호출되게 한다.
- MIDI 2.0/MPE 지원 범위는 architect ADR을 따른다.
