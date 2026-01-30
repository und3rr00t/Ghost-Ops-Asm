# PIC-Kernel-Hunter (x64 Assembly)

A research project focused on writing **Position Independent Code (PIC)** in x64 Assembly. This tool demonstrates how to "hunt" for system DLLs in memory without relying on static offsets or the standard C library.

## How it Works

### 1. The PEB (Process Environment Block)
The PEB is a data structure used by the Windows operating system internally. It contains information about the loaded modules (DLLs) of a process. In x64 Windows, we access the PEB via the **GS register** at offset `0x60`.

### 2. GS vs FS Registers
* **FS Register:** Used in x86 (32-bit) to point to the Thread Information Block (TIB).
* **GS Register:** Used in x64 (64-bit). This is a common pitfall for beginners; using `FS` on a 64-bit system will cause an immediate crash.

### 3. Stack Alignment (The 16-Byte Rule)
The Windows x64 ABI requires that the stack pointer (`RSP`) be aligned to a **16-byte boundary** before calling any function. This project includes a manual alignment check:
`and rsp, -16`
Failure to align the stack is the #1 reason why shellcode fails when injected into remote processes.

## Educational Purpose
This code is a **Proof of Concept**. It is intended for:
* Security researchers learning low-level Windows internals.
* Developers interested in writing library-independent Assembly.
* Red Teamers studying EDR evasion techniques (Direct memory parsing).

## Usage
1. Use the provided `Makefile` to generate a `.bin` file.
    ```
    make all
    ```
2. Assemble the code using `nasm`.
    ```
    nasm -f bin find_kernel32.asm -o hunter.bin
    ```
3. Use the C-Stub (provided in `/tests`) to execute the binary in memory.
    ```
    x86_64-w64-mingw32-gcc tests/test_stub.c -o shellcode_launcher.exe

    wine shellcode_launcher.exe
    ```

## Author

**und3rr00t**
* **Security Researcher** & **Bug Bounty Hunter**
* **Student** at **1337 (UM6P)**
---
*I am a Linux enthusiast and security researcher focused on understanding the deep internals of operating systems through manual memory manipulation and custom algorithm implementation.*
