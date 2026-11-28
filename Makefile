CXX = x86_64-w64-mingw32-g++
CXXFLAGS = -Wall -Wextra -O2 -static -static-libgcc -static-libstdc++

TARGET_MAIN = win_test.exe
TARGET_PRINTER = printer.exe

.PHONY: all clean run re

all: re

re: clean $(TARGET_PRINTER) $(TARGET_MAIN) run

$(TARGET_PRINTER): printer.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

$(TARGET_MAIN): main.cpp
	$(CXX) $(CXXFLAGS) $< -o $@

run:
	WINEDEBUG=-all wine $(TARGET_MAIN)

clean:
	rm -f $(TARGET_MAIN) $(TARGET_PRINTER)
