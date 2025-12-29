# oatpp 完整编译脚本 - 生成所有平台和配置的库
# 生成 x64/x86 的 Debug/Release 版本

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "oatpp 多配置编译脚本" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

# 设置当前目录
Set-Location $PSScriptRoot

Write-Host ""

# ====================================
# 编译 x64 Debug
# ====================================
Write-Host "[1/4] 正在配置 x64 Debug..." -ForegroundColor Yellow
$INSTALL_DIR = Join-Path $PSScriptRoot "install\x64-debug"
$buildDir = "build\x64-debug"
if (-not (Test-Path $buildDir)) {
  New-Item -ItemType Directory -Path $buildDir -Force | Out-Null
}
Set-Location $buildDir

cmake ..\.. -A x64 -DCMAKE_INSTALL_PREFIX="$INSTALL_DIR" -DOATPP_BUILD_TESTS=OFF
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x64 Debug 配置失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}

Write-Host "[1/4] 正在编译 x64 Debug..." -ForegroundColor Yellow
cmake --build . --config Debug
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x64 Debug 编译失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}

Write-Host "[1/4] 正在安装 x64 Debug..." -ForegroundColor Yellow
cmake --install . --config Debug
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x64 Debug 安装失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}
Set-Location ..\..
Write-Host "[1/4] x64 Debug 完成!" -ForegroundColor Green
Write-Host ""

# ====================================
# 编译 x64 Release
# ====================================
Write-Host "[2/4] 正在配置 x64 Release..." -ForegroundColor Yellow
$INSTALL_DIR = Join-Path $PSScriptRoot "install\x64-release"
$buildDir = "build\x64-release"
if (-not (Test-Path $buildDir)) {
  New-Item -ItemType Directory -Path $buildDir -Force | Out-Null
}
Set-Location $buildDir

cmake ..\.. -A x64 -DCMAKE_INSTALL_PREFIX="$INSTALL_DIR" -DOATPP_BUILD_TESTS=OFF
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x64 Release 配置失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}

Write-Host "[2/4] 正在编译 x64 Release..." -ForegroundColor Yellow
cmake --build . --config Release
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x64 Release 编译失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}

Write-Host "[2/4] 正在安装 x64 Release..." -ForegroundColor Yellow
cmake --install . --config Release
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x64 Release 安装失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}
Set-Location ..\..
Write-Host "[2/4] x64 Release 完成!" -ForegroundColor Green
Write-Host ""

# ====================================
# 编译 x86 Debug
# ====================================
Write-Host "[3/4] 正在配置 x86 Debug..." -ForegroundColor Yellow
$INSTALL_DIR = Join-Path $PSScriptRoot "install\x86-debug"
$buildDir = "build\x86-debug"
if (-not (Test-Path $buildDir)) {
  New-Item -ItemType Directory -Path $buildDir -Force | Out-Null
}
Set-Location $buildDir

cmake ..\.. -A Win32 -DCMAKE_INSTALL_PREFIX="$INSTALL_DIR" -DOATPP_BUILD_TESTS=OFF
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x86 Debug 配置失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}

Write-Host "[3/4] 正在编译 x86 Debug..." -ForegroundColor Yellow
cmake --build . --config Debug
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x86 Debug 编译失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}

Write-Host "[3/4] 正在安装 x86 Debug..." -ForegroundColor Yellow
cmake --install . --config Debug
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x86 Debug 安装失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}
Set-Location ..\..
Write-Host "[3/4] x86 Debug 完成!" -ForegroundColor Green
Write-Host ""

# ====================================
# 编译 x86 Release
# ====================================
Write-Host "[4/4] 正在配置 x86 Release..." -ForegroundColor Yellow
$INSTALL_DIR = Join-Path $PSScriptRoot "install\x86-release"
$buildDir = "build\x86-release"
if (-not (Test-Path $buildDir)) {
  New-Item -ItemType Directory -Path $buildDir -Force | Out-Null
}
Set-Location $buildDir

cmake ..\.. -A Win32 -DCMAKE_INSTALL_PREFIX="$INSTALL_DIR" -DOATPP_BUILD_TESTS=OFF
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x86 Release 配置失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}

Write-Host "[4/4] 正在编译 x86 Release..." -ForegroundColor Yellow
cmake --build . --config Release
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x86 Release 编译失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}

Write-Host "[4/4] 正在安装 x86 Release..." -ForegroundColor Yellow
cmake --install . --config Release
if ($LASTEXITCODE -ne 0) {
  Write-Host "错误: x86 Release 安装失败" -ForegroundColor Red
  Read-Host "按任意键退出"
  exit 1
}
Set-Location ..\..
Write-Host "[4/4] x86 Release 完成!" -ForegroundColor Green
Write-Host ""

# ====================================
# 完成
# ====================================
Write-Host "====================================" -ForegroundColor Cyan
Write-Host "所有配置编译完成!" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "生成的文件:" -ForegroundColor Green
Write-Host "  - build\x64-debug\    (x64 Debug 构建)" -ForegroundColor White
Write-Host "  - build\x64-release\  (x64 Release 构建)" -ForegroundColor White
Write-Host "  - build\x86-debug\    (x86 Debug 构建)" -ForegroundColor White
Write-Host "  - build\x86-release\  (x86 Release 构建)" -ForegroundColor White
Write-Host ""
Write-Host "库文件位置:" -ForegroundColor Green
Write-Host "  - install\x64-debug\lib\oatpp-1.4.0\    (x64 Debug)" -ForegroundColor White
Write-Host "  - install\x64-release\lib\oatpp-1.4.0\  (x64 Release)" -ForegroundColor White
Write-Host "  - install\x86-debug\lib\oatpp-1.4.0\    (x86 Debug)" -ForegroundColor White
Write-Host "  - install\x86-release\lib\oatpp-1.4.0\  (x86 Release)" -ForegroundColor White
Write-Host ""
Read-Host "按任意键退出"
