PROGRAM_NAME = HW-Assembly

all:
	@if [ ! -d "build" ]; then mkdir -p build; fi
	cd build && mkdir bin && nasm -f elf64 ../src/Main.asm -o Main.o  && ld Main.o -o bin/${PROGRAM_NAME}

run: all
	./build/bin/$(PROGRAM_NAME)

clean:
	rm -rf build
