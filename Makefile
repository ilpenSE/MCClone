# Makefile ile CMake workflow
.PHONY: all build run clean debug

# Varsayılan hedef
all: build

# CMake configure + build
build:
	mkdir -p build
	cd build && cmake .. -G "MinGW Makefiles"
	cd build && mingw32-make

# Programı çalıştır
run: build
	cd build && ./MCClone.exe

# GDB debug
debug: build
	cd build && gdb ./MCClone.exe

# Temizle
clean:
	if exist build rmdir /S /Q build


format:
	cd src && clang-format -i *.cpp *.h
