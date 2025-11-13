@echo off
echo 編譯EDR測試程式...

REM 檢查必要工具
where nasm >nul 2>&1
if %errorlevel% neq 0 (
    echo 錯誤: 未找到nasm，請安裝NASM並添加到PATH
    pause
    exit /b 1
)

where g++ >nul 2>&1
if %errorlevel% neq 0 (
    echo 錯誤: 未找到g++，請安裝MinGW-w64或Cygwin
    pause
    exit /b 1
)

echo 編譯syscalls.asm...
nasm -f win64 syscalls.asm -o syscalls.obj
if %errorlevel% neq 0 (
    echo NASM編譯失敗
    pause
    exit /b 1
)

echo 編譯main.cpp...
g++ -c main.cpp -o main.obj -static
if %errorlevel% neq 0 (
    echo g++編譯失敗
    pause
    exit /b 1
)

echo 鏈接執行檔...
g++ -o edr_test.exe main.obj syscalls.obj -static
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