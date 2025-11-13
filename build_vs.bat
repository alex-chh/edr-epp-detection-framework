@echo off
echo 使用Visual Studio編譯EDR測試程式...

REM 檢查Visual Studio環境
call "%ProgramFiles%\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat" 2>nul
if %errorlevel% neq 0 (
    call "%ProgramFiles%\Microsoft Visual Studio\2019\Community\VC\Auxiliary\Build\vcvars64.bat" 2>nul
)
if %errorlevel% neq 0 (
    echo 錯誤: 未找到Visual Studio，請安裝Visual Studio 2019或2022
    pause
    exit /b 1
)

echo 編譯syscalls.asm...
nasm -f win64 syscalls.asm -o syscalls.obj
if %errorlevel% neq 0 (
    echo NASM編譯失敗，請安裝NASM
    echo 下載: https://www.nasm.us/
    pause
    exit /b 1
)

echo 編譯main.cpp...
cl /c /EHsc /O2 main.cpp
if %errorlevel% neq 0 (
    echo cl編譯失敗
    pause
    exit /b 1
)

echo 鏈接執行檔...
link /OUT:edr_test.exe main.obj syscalls.obj /SUBSYSTEM:CONSOLE
if %errorlevel% neq 0 (
    echo 鏈接失敗
    pause
    exit /b 1
)

echo 清理臨時檔案...
del *.obj

echo 編譯完成！執行檔: edr_test.exe
echo.
echo 注意: 此程式僅供合法安全測試使用
pause