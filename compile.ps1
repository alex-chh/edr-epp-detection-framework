# EDR測試程式編譯腳本
Write-Host "編譯EDR測試程式..." -ForegroundColor Green

# 檢查是否有可用的編譯器
$compilers = @('cl', 'g++', 'clang++')
$foundCompiler = $null

foreach ($compiler in $compilers) {
    $path = Get-Command $compiler -ErrorAction SilentlyContinue
    if ($path) {
        $foundCompiler = $compiler
        Write-Host "找到編譯器: $foundCompiler" -ForegroundColor Yellow
        break
    }
}

if (-not $foundCompiler) {
    Write-Host "錯誤: 未找到任何C++編譯器" -ForegroundColor Red
    Write-Host "請安裝以下之一:" -ForegroundColor Yellow
    Write-Host "1. Visual Studio (包含cl.exe)" -ForegroundColor Yellow
    Write-Host "2. MinGW-w64 (包含g++.exe)" -ForegroundColor Yellow
    Write-Host "3. LLVM (包含clang++.exe)" -ForegroundColor Yellow
    exit 1
}

# 根據編譯器選擇編譯命令
switch ($foundCompiler) {
    'cl' {
        Write-Host "使用Visual Studio編譯器..." -ForegroundColor Cyan
        $compileCmd = "cl /EHsc /O2 /Fedr_test.exe main_no_asm.cpp"
    }
    'g++' {
        Write-Host "使用GCC編譯器..." -ForegroundColor Cyan
        $compileCmd = "g++ -o edr_test.exe main_no_asm.cpp -static"
    }
    'clang++' {
        Write-Host "使用Clang編譯器..." -ForegroundColor Cyan
        $compileCmd = "clang++ -o edr_test.exe main_no_asm.cpp -static"
    }
}

# 執行編譯
Write-Host "執行編譯命令: $compileCmd" -ForegroundColor Gray
Invoke-Expression $compileCmd

if ($LASTEXITCODE -eq 0) {
    Write-Host "編譯成功! 執行檔: edr_test.exe" -ForegroundColor Green
    Write-Host ""
    Write-Host "注意: 此程式僅供合法安全測試使用" -ForegroundColor Yellow
    Write-Host "請在適當的測試環境中運行" -ForegroundColor Yellow
} else {
    Write-Host "編譯失敗，請檢查錯誤訊息" -ForegroundColor Red
    exit 1
}