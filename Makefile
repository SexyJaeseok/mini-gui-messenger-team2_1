CC = gcc
CXX = g++
CFLAGS = -std=c11 -D_POSIX_C_SOURCE=200809L -Wall -Wextra -Wpedantic -O2 -g
CXXFLAGS = -std=c++17 -Wall -Wextra -Wpedantic -O2 -g -fPIC
QT = Qt5Widgets Qt5Network

.PHONY: all server gui test clean
all: server gui
server: bin/chat_server bin/chat_client
gui: bin/messenger
bin:
	mkdir -p bin
bin/chat_server: src/chat_server.c src/net.h | bin
	$(CC) $(CFLAGS) $< -o $@
bin/chat_client: src/chat_client.c src/net.h | bin
	$(CC) $(CFLAGS) $< -o $@
bin/messenger: src/messenger.cpp src/file_transfer.cpp src/file_transfer.h | bin
	$(CXX) $(CXXFLAGS) src/messenger.cpp src/file_transfer.cpp -o $@ $$(pkg-config --cflags --libs $(QT))
bin/transfer_test: tests/transfer_test.cpp src/file_transfer.cpp src/file_transfer.h | bin
	$(CXX) $(CXXFLAGS) -Isrc tests/transfer_test.cpp src/file_transfer.cpp -o $@ $$(pkg-config --cflags --libs Qt5Core)
bin/stream_transfer_test: tests/stream_transfer_test.cpp src/file_transfer.cpp src/file_transfer.h | bin
	$(CXX) $(CXXFLAGS) -Isrc tests/stream_transfer_test.cpp src/file_transfer.cpp -o $@ $$(pkg-config --cflags --libs Qt5Core)
test: all bin/transfer_test bin/stream_transfer_test
	bin/transfer_test
	bin/stream_transfer_test
	python3 tests/stream_protocol.py
	QT_QPA_PLATFORM=offscreen python3 tests/gui_smoke.py
	QT_QPA_PLATFORM=offscreen python3 tests/gui_transfer_cases.py
clean:
	rm -f bin/chat_server bin/chat_client bin/messenger bin/transfer_test bin/stream_transfer_test
