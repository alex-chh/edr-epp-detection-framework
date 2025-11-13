@echo off
echo 編譯簡化版EDR測試程式...

REM 檢查Visual Studio環境
call "%ProgramFiles%\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat" 2>nul
if %errorlevel% neq 0 (
    call "%ProgramFiles%\Microsoft Visual Studio\2019\Community\VC\Auxiliary\Build\vcvars64.bat" 2>nul
)
if %errorlevel% neq 0 (
    echo 錯誤: 未找到Visual Studio，請安裝Visual Studio 2019或2022
    echo 或者使用已安裝的編譯器手動編譯:
    echo cl /EHsc /O2 main_no_asm.cpp /Fedr_test.exe
    pause
    exit /b 1
)

echo 編譯main_no_asm.cpp...
cl /EHsc /O2 main_no_asm.cpp /Fedr_test.exe
if %errorlevel% neq 0 (
    echo 編譯失敗
    pause
    exit /b 1
)

echo 編譯完成！執行檔: edr_test.exe
echo.
echo 注意: 此程式僅供合法安全測試使用
pause