# mini-gui-messenger-team2_1

오픈소스프로젝트 팀프로젝트 2. 채팅과 파일 전송이 가능한 GUI 메신저 (팀 3명)

## 기능
| 번호 | 요구사항 | 구현 |
|---|---|---|
| 1 | 채팅방 구성과 사용자 등록 기능을 가진 소켓 서버 | `src/chat_server.c` - `REGISTER`, `JOIN`, `ROOMS`, `USERS` |
| 2 | 개인과제의 소켓 채팅 프로그램을 활용한 채팅 | 같은 방 사용자에게만 `broadcast()` 로 전달 |
| 3 | GTK 또는 Qt 로 GUI 클라이언트 작성 | Qt 5 (`src/messenger.cpp`) |
| 4 | 파일 전송 | 32KiB 조각 전송, 받는 쪽에서 크기와 SHA-256 확인 후 저장 (`src/file_transfer.cpp`) |

## 역할 분담
| 담당 | 내용 | 위치 |
|---|---|---|
| 박재석 | 서버, 통신 규약 | `src/chat_server.c`, `src/net.h`, `src/chat_client.c` (터미널 시험용) |
| 김시현 | Qt GUI 클라이언트 | `src/messenger.cpp` |
| 임채민 | 파일 전송 모듈, 시험 | `src/file_transfer.cpp`, `src/file_transfer.h`, `tests/` |

## 통신 규약
한 줄(LF)에 메시지 하나, 명령과 인자는 탭으로 구분한다. 채팅 본문과 파일 조각은 Base64 로 보낸다.
자세한 형식은 `PROTOCOL.md` 에 있다.

| 메시지 | 방향 | 내용 |
|---|---|---|
| `REGISTER 이름` | 클라이언트 → 서버 | 사용자 등록 (중복 이름 거부), lobby 방에 들어감 |
| `JOIN 방` | 클라이언트 → 서버 | 방을 만들거나 들어감 |
| `ROOMS`, `USERS` | 클라이언트 → 서버 | 방 목록, 같은 방 사용자 목록 |
| `SAY` / `CHAT` | 양쪽 | 같은 방 사용자에게 채팅 전달 |
| `FBEGIN`, `FDATA`, `FEND` | 양쪽 | 파일 전송 시작, 조각, 끝 |
| `FACK`, `FDONE` | 양쪽 | 받는 쪽 저장 결과, 모든 수신자 저장 완료 |

## 빌드와 실행
Qt 5 개발 패키지가 필요하다. (Ubuntu: `sudo apt install qtbase5-dev`)
```
make                 # bin/chat_server, bin/chat_client, bin/messenger
./bin/chat_server    # 기본 포트 9000
./bin/messenger      # 창마다 이름을 다르게 해서 여러 개 실행
make test            # 파일 전송 모듈, 서버 규약, GUI 시험
```
서버는 최대 32명까지 접속할 수 있고, 파일 하나는 256KiB 까지 보낼 수 있다.
시험 기록과 실행 화면은 `evidence/` 에 있다.
