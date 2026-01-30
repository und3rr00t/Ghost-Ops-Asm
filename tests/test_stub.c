#include <windows.h>
#include <stdio.h>

int main() {
    unsigned char shellcode[] = { 0x55, 0x48, 0x89, 0xe5, 0x48, 0x83, 0xe4, 0xf0 }; 

    printf("[+] Allocating memory for shellcode...\n");
    void *exec = VirtualAlloc(0, sizeof(shellcode), MEM_COMMIT, PAGE_EXECUTE_READWRITE);

    if (exec) {
        printf("[+] Copying shellcode and executing...\n");
        memcpy(exec, shellcode, sizeof(shellcode));
        ((void(*)())exec)();
        printf("[+] Execution finished successfully.\n");
    }

    return 0;
}
