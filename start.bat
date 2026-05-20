@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ==========================================
echo   远程 Markdown 流式阅读器 - Windows 启动
echo ==========================================
echo.

:: 检查 Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未找到 Python
    echo 请先安装 Python 3.8 或更高版本
    echo 下载地址: https://www.python.org/downloads/
    pause
    exit /b 1
)

:: 显示 Python 版本
for /f "tokens=2" %%i in ('python --version 2^>^&1') do set PYTHON_VERSION=%%i
echo ✓ Python 版本: %PYTHON_VERSION%

:: 进入后端目录
cd /d "%~dp0backend"

:: 检查并创建虚拟环境
if not exist "venv" (
    echo.
    echo 创建虚拟环境...
    python -m venv venv
    if %errorlevel% neq 0 (
        echo 警告: 虚拟环境创建失败，将使用系统 Python
    ) else (
        echo ✓ 虚拟环境创建成功
    )
)

:: 激活虚拟环境
if exist "venv\Scripts\activate.bat" (
    call venv\Scripts\activate.bat
    echo ✓ 虚拟环境已激活
)

:: 检查依赖
echo.
echo 检查依赖...
python -c "import fastapi, uvicorn" >nul 2>&1
if %errorlevel% neq 0 (
    echo 安装依赖...
    pip install -r requirements.txt
    if %errorlevel% neq 0 (
        echo 错误: 依赖安装失败
        pause
        exit /b 1
    )
    echo ✓ 依赖安装成功
) else (
    echo ✓ 依赖已就绪
)

:: 检查 .env 文件
echo.
set CURRENT_DIR=%~dp0
set CURRENT_DIR=%CURRENT_DIR:~0,-1%
set MARKDOWN_DIR=%CURRENT_DIR%\markdown_files

if not exist ".env" (
    echo 创建默认配置...
    echo MARKDOWN_BASE_DIR=%MARKDOWN_DIR%> .env
    echo HOST=0.0.0.0>> .env
    echo PORT=8000>> .env
    echo ✓ 已创建 .env 配置文件
) else (
    echo ✓ 使用现有 .env 配置
)

:: 显示启动信息
echo.
echo ==========================================
echo   启动信息
echo ==========================================
echo.
echo 基础目录: %MARKDOWN_DIR%
echo 服务地址: http://localhost:8000
echo API 文档: http://localhost:8000/docs
echo.
echo 按 Ctrl+C 停止服务器
echo.
echo ==========================================
echo.

:: 启动服务器
python server.py

:: 如果服务器异常退出
if %errorlevel% neq 0 (
    echo.
    echo 服务器异常退出，错误代码: %errorlevel%
    pause
)

endlocal
