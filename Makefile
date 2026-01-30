AS = nasm
ASFLAGS = -f win64
LD = x86_64-w64-mingw32-ld
LDFLAGS = -mi386pep --subsystem console

all: hunter.exe hunter.bin

hunter.exe: find_kernel32.obj
	$(LD) $(LDFLAGS) -o hunter.exe find_kernel32.obj

hunter.bin: find_kernel32.asm
	$(AS) -f bin find_kernel32.asm -o hunter.bin

find_kernel32.obj: find_kernel32.asm
	$(AS) $(ASFLAGS) find_kernel32.asm -o find_kernel32.obj

clean:
	del *.obj *.exe *.bin
