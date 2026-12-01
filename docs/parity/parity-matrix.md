# 기능 동등성 매트릭스 (Parity Matrix)

기준 제품의 기능 영역 목록과 우리 구현 상태. **이 파일이 "얼마나 진행됐는가"의 유일한 기준이다.**

- 상태: `미분석` → `사양완료` → `구현중` → `구현됨` → `검증됨`
- `구현됨`까지는 담당 역할이, `검증됨`은 qa-parity만 변경한다.
- 이 표는 1단계(영역) 시드다. product-analyst가 M0에서 영역마다 2단계 항목(`TRK-001` 형식 ID)으로 세분화해
  `docs/parity/<영역>.md`로 분리하고, 여기에는 영역별 집계만 남긴다.

| ID | 기능 영역 | 주 담당 | 마일스톤 | 항목 수 | 검증됨 | 상태 |
|---|---|---|---|---|---|---|
| PRJ | 프로젝트 관리(생성/저장/템플릿/대안 버전/자동 백업/에셋 관리) | project-model | M1 | - | 0 | 미분석 |
| TRN | 트랜스포트·컨트롤 바·LCD·메트로놈·사이클·카운트인 | audio-engine, ui-shell | M1 | - | 0 | 미분석 |
| TRK | 트랙 영역(오디오/소프트웨어 악기/외부 MIDI 트랙, 헤더, 줌, 스냅, 그리드) | ui-shell | M1 | - | 0 | 미분석 |
| RGN | 리전 편집(이동/분할/결합/루프/페이드/크로스페이드/도구 메뉴) | project-model, ui-shell | M1 | - | 0 | 미분석 |
| REC | 오디오·MIDI 녹음(테이크 폴더, 컴핑, 펀치, 리플레이스, 사이클 녹음) | audio-engine | M2 | - | 0 | 미분석 |
| MIX | 믹서(채널 스트립, 인서트, 센드, 버스/Aux, VCA, 그룹, 미터링) | ui-editors, audio-engine | M2 | - | 0 | 미분석 |
| RTE | 라우팅·트랙 스택(폴더/합산)·사이드체인·지연 보상 | audio-engine | M2 | - | 0 | 미분석 |
| AUT | 오토메이션(트랙/리전 기반, 모드 Read/Touch/Latch/Write, 곡선 편집) | project-model, ui-editors | M2 | - | 0 | 미분석 |
| PLG | 플러그인 호스팅(AU/VST3 스캔, 검증, 프리셋, 플러그인 창, MIDI FX 슬롯) | plugin-host | M2 | - | 0 | 미분석 |
| PNO | 피아노 롤 에디터(노트 편집, 벨로시티, 퀀타이즈, 스케일, MIDI Draw) | ui-editors, midi-sequencing | M3 | - | 0 | 미분석 |
| MID | MIDI 처리(퀀타이즈/그루브/트랜스포즈/리전 파라미터, MIDI 변환, 이벤트 리스트) | midi-sequencing | M3 | - | 0 | 미분석 |
| STP | 스텝 시퀀서·패턴 리전 | midi-sequencing, ui-editors | M3 | - | 0 | 미분석 |
| AED | 오디오 트랙/파일 에디터(샘플 단위 편집, 트랜지언트, 정규화, 리버스) | ui-editors, dsp-effects | M3 | - | 0 | 미분석 |
| FLX | 타임 스트레칭·피치 편집(트랜지언트 기반 타임 보정, 노트 단위 피치 보정) | dsp-effects | M4 | - | 0 | 미분석 |
| TMP | 템포·박자·조표·마커·편곡 글로벌 트랙, 템포 자동 분석/추종 | project-model | M3 | - | 0 | 미분석 |
| FXS | 기본 이펙트(EQ, 다이내믹스, 리버브, 딜레이, 모듈레이션, 디스토션, 앰프, 필터, 피치, 유틸리티, 미터) | dsp-effects | M3–M5 | - | 0 | 미분석 |
| INS | 기본 악기(샘플러, 간이 샘플러, 드럼 머신, 감산/FM/웨이브테이블/물리 모델링 신스, 빈티지 건반) | instruments | M4–M5 | - | 0 | 미분석 |
| LIB | 라이브러리·패치·채널 스트립 설정·루프 브라우저·미디어 브라우저 | ui-shell, project-model | M4 | - | 0 | 미분석 |
| CLP | 클립 런처 그리드(셀, 씬, 퍼포먼스 녹음) | ui-editors, audio-engine | M5 | - | 0 | 미분석 |
| SCR | 악보 에디터(기보, 스태프 스타일, 가사/코드, 파트 추출, 인쇄) | ui-editors | M5 | - | 0 | 미분석 |
| DRM | 자동 반주 연주자(드럼/베이스/건반 패턴 생성 트랙) | midi-sequencing | M6 | - | 0 | 미분석 |
| SMC | 스마트 컨트롤(매크로 매핑)·MIDI 학습·컨트롤 서피스 프로토콜 | ui-editors, midi-sequencing | M5 | - | 0 | 미분석 |
| SUR | 서라운드·공간 음향(패너, 베드/오브젝트, 바이노럴 모니터링) | audio-engine, dsp-effects | M6 | - | 0 | 미분석 |
| VID | 동영상 트랙·타임코드 동기·씬 마커 | ui-shell, audio-engine | M6 | - | 0 | 미분석 |
| EXP | 바운스·스템 내보내기·프리즈·가져오기/내보내기(MIDI, AAF, MusicXML, 오디오 포맷) | audio-engine, project-model | M2–M5 | - | 0 | 미분석 |
| AIA | 분석 보조 기능(스템 분리, 마스터링 보조, 코드 인식) | dsp-effects | M6 | - | 0 | 미분석 |
| KEY | 키 명령 편집기·도구 메뉴·화면 구성 저장·환경설정·프로젝트 설정 | ui-shell | M1–M5 | - | 0 | 미분석 |
| ENV | MIDI 신호 흐름 객체 편집기(가상 MIDI 라우팅/변환 오브젝트) | midi-sequencing, ui-editors | M6 | - | 0 | 미분석 |
| RMT | 원격 제어 앱 연동(네트워크 제어 프로토콜) | build-release | M6 | - | 0 | 미분석 |
