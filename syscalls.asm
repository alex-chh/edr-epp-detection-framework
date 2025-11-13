BITS 64

section .text

global NtAllocateVirtualMemory
NtAllocateVirtualMemory:
    mov r10, rcx
    mov eax, 18h
    syscall
    ret

global NtProtectVirtualMemory
NtProtectVirtualMemory:
    mov r10, rcx
    mov eax, 50h
    syscall
    ret

global NtCreateThreadEx
NtCreateThreadEx:
    mov r10, rcx
    mov eax, 0C7h
    syscall
    ret

global NtWaitForSingleObject
NtWaitForSingleObject:
    mov r10, rcx
    mov eax, 4h
    syscall
    ret

global NtClose
NtClose:
    mov r10, rcx
    mov eax, 0Fh
    syscall
    ret