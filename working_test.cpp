#include <windows.h>
#include <iostream>

// Function prototype for shellcode execution
DWORD WINAPI ExecuteShellcode(LPVOID lpParam) {
    std::cout << "Shellcode execution started" << std::endl;
    
    // Use standard Windows API to launch calculator
    STARTUPINFOA si = { sizeof(si) };
    PROCESS_INFORMATION pi;
    
    if (CreateProcessA(
        nullptr,
        "calc.exe",
        nullptr,
        nullptr,
        FALSE,
        0,
        nullptr,
        nullptr,
        &si,
        &pi
    )) {
        std::cout << "Calculator launched successfully" << std::endl;
        CloseHandle(pi.hProcess);
        CloseHandle(pi.hThread);
    } else {
        std::cout << "Failed to launch calculator: " << GetLastError() << std::endl;
    }
    
    return 0;
}

int main() {
    std::cout << "EDR/EPP Working Test - Using Standard APIs" << std::endl;
    
    // Test 1: Direct process creation
    std::cout << "\n=== Test 1: Direct CreateProcess ===" << std::endl;
    STARTUPINFOA si1 = { sizeof(si1) };
    PROCESS_INFORMATION pi1;
    
    BOOL result1 = CreateProcessA(
        nullptr,
        "calc.exe",
        nullptr,
        nullptr,
        FALSE,
        0,
        nullptr,
        nullptr,
        &si1,
        &pi1
    );
    
    std::cout << "CreateProcess result: " << (result1 ? "Success" : "Failed") << std::endl;
    if (result1) {
        CloseHandle(pi1.hProcess);
        CloseHandle(pi1.hThread);
    }
    
    Sleep(2000);
    
    // Test 2: Thread-based execution
    std::cout << "\n=== Test 2: Thread Execution ===" << std::endl;
    HANDLE hThread = CreateThread(
        nullptr,
        0,
        ExecuteShellcode,
        nullptr,
        0,
        nullptr
    );
    
    if (hThread) {
        std::cout << "Thread created successfully" << std::endl;
        WaitForSingleObject(hThread, 3000);
        CloseHandle(hThread);
    } else {
        std::cout << "Thread creation failed: " << GetLastError() << std::endl;
    }
    
    // Test 3: Memory allocation test
    std::cout << "\n=== Test 3: Memory Operations ===" << std::endl;
    LPVOID mem = VirtualAlloc(nullptr, 4096, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE);
    if (mem) {
        std::cout << "Memory allocated: " << mem << std::endl;
        
        DWORD oldProtect;
        if (VirtualProtect(mem, 4096, PAGE_EXECUTE_READ, &oldProtect)) {
            std::cout << "Memory protection changed successfully" << std::endl;
        } else {
            std::cout << "Memory protection change failed: " << GetLastError() << std::endl;
        }
        
        VirtualFree(mem, 0, MEM_RELEASE);
        std::cout << "Memory freed" << std::endl;
    }
    
    std::cout << "\n=== Test Completed ===" << std::endl;
    std::cout << "Check if calculator windows appeared and EDR logs for detection!" << std::endl;
    
    return 0;
}