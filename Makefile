LLVM=$(HOME)/llvm-project/build/debug-rv
CLANG=$(LLVM)/bin/clang

ISA=rv32imc

SPIKE=spike

KERNEL_CFLAGS=--target=riscv32 -march=$(ISA) -O0 -DKERNEL

run: kernel
	$(SPIKE) --isa=$(ISA) -m0x00002000:0xFFFE000,0x10000000:0x70000000,0x80000000:0x80000000 kernel

kernel: Makefile kernel.lds init.S kernel.c htif.c htif.h util.c util.h
	$(CLANG) $(KERNEL_CFLAGS) -c init.S
	$(CLANG) $(KERNEL_CFLAGS) -c kernel.c
	$(CLANG) $(KERNEL_CFLAGS) -c htif.c
	$(CLANG) $(KERNEL_CFLAGS) -c util.c
	$(CLANG) --target=riscv32 -fuse-ld=$(LLVM)/bin/ld.lld -nostdlib -static -Wl,-T,kernel.lds -o kernel init.o kernel.o htif.o util.o

clean:
	rm -f *.o
	rm -f kernel

.PHONY: run clean
