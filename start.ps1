# 远程 Markdown 流式阅读器 - Windows PowerShell 启动脚本

# 设置控制台编码为 UTF-8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  远程 Markdown 流式阅读器 - Windows 启动" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# 检查 Python
try {
    $pythonVersion = python --version 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "Python not found"
    }
    Write-Host "✓ $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "错误: 未找到 Python" -ForegroundColor Red
    Write-Host "请先安装 Python 3.8 或更高版本" -ForegroundColor Yellow
    Write-Host "下载地址: https://www.python.org/downloads/" -ForegroundColor Yellow
    Read-Host "按 Enter 键退出"
    exit 1
}

# 获取脚本所在目录
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$backendDir = Join-Path $scriptDir "backend"
$markdownDir = Join-Path $scriptDir "markdown_files"

# 进入后端目录
Set-Location $backendDir

# 检查并创建虚拟环境
$venvPath = Join-Path $backendDir "venv"
if (-not (Test-Path $venvPath)) {
    Write-Host ""
    Write-Host "创建虚拟环境..." -ForegroundColor Yellow
    python -m venv venv
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ 虚拟环境创建成功" -ForegroundColor Green
    } else {
        Write-Host "警告: 虚拟环境创建失败，将使用系统 Python" -ForegroundColor Yellow
    }
}

# 激活虚拟环境
$activateScript = Join-Path $venvPath "Scripts\Activate.ps1"
if (Test-Path $activateScript) {
    & $activateScript
    Write-Host "✓ 虚拟环境已激活" -ForegroundColor Green
}

# 检查依赖
Write-Host ""
Write-Host "检查依赖..." -ForegroundColor Yellow
$dependenciesOk = $true
try {
    python -c "import fastapi, uvicorn" 2>$null
    if ($LASTEXITCODE -ne 0) {
        $dependenciesOk = $false
    }
} catch {
    $dependenciesOk = $false
}

if (-not $dependenciesOk) {
    Write-Host "安装依赖..." -ForegroundColor Yellow
    pip install -r requirements.txt
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ 依赖安装成功" -ForegroundColor Green
    } else {
        Write-Host "错误: 依赖安装失败" -ForegroundColor Red
        Read-Host "按 Enter 键退出"
        exit 1
    }
} else {
    Write-Host "✓ 依赖已就绪" -ForegroundColor Green
}

# 检查 .env 文件
Write-Host ""
$envFile = Join-Path $backendDir ".env"
if (-not (Test-Path $envFile)) {
    Write-Host "创建默认配置..." -ForegroundColor Yellow
    $defaultEnv = @"
MARKDOWN_BASE_DIR=$markdownDir
HOST=0.0.0.0
PORT=8000
"@
    $defaultEnv | Out-File -FilePath $envFile -Encoding UTF8
    Write-Host "✓ 已创建 .env 配置文件" -ForegroundColor Green
} else {
    Write-Host "✓ 使用现有 .env 配置" -ForegroundColor Green
}

# 显示启动信息
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  启动信息" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "基础目录: $markdownDir" -ForegroundColor White
Write-Host "服务地址: " -NoNewline -ForegroundColor White
Write-Host "http://localhost:8000" -ForegroundColor Green
Write-Host "API 文档: " -NoNewline -ForegroundColor White
Write-Host "http://localhost:8000/docs" -ForegroundColor Green
Write-Host ""
Write-Host "按 Ctrl+C 停止服务器" -ForegroundColor Yellow
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# 启动服务器
try {
    python server.py
} catch {
    Write-Host ""
    Write-Host "服务器异常退出: $_" -ForegroundColor Red
}

Read-Host "按 Enter 键退出"
