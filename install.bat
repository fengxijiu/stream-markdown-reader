@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ==========================================
echo   远程 Markdown 流式阅读器 - Windows 安装
echo ==========================================
echo.

:: 检查管理员权限
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo 提示: 建议以管理员身份运行此脚本
    echo.
)

:: 检查 Python
echo [1/5] 检查 Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ✗ 未找到 Python
    echo.
    echo 请按以下步骤安装 Python:
    echo 1. 访问 https://www.python.org/downloads/
    echo 2. 下载 Python 3.8 或更高版本
    echo 3. 运行安装程序
    echo 4. 重要: 勾选 "Add Python to PATH"
    echo 5. 点击 "Install Now"
    echo.
    echo 安装完成后，请重新运行此脚本
    echo.
    pause
    exit /b 1
)

for /f "tokens=2" %%i in ('python --version 2^>^&1') do set PYTHON_VERSION=%%i
echo ✓ Python %PYTHON_VERSION% 已安装

:: 检查 pip
echo.
echo [2/5] 检查 pip...
pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ✗ pip 未找到，尝试安装...
    python -m ensurepip --default-pip
    if %errorlevel% neq 0 (
        echo ✗ pip 安装失败
        pause
        exit /b 1
    )
)
echo ✓ pip 已就绪

:: 升级 pip
echo.
echo [3/5] 升级 pip...
python -m pip install --upgrade pip >nul 2>&1
echo ✓ pip 已升级

:: 进入后端目录
cd /d "%~dp0backend"

:: 创建虚拟环境
echo.
echo [4/5] 创建虚拟环境...
if exist "venv" (
    echo ✓ 虚拟环境已存在
) else (
    python -m venv venv
    if %errorlevel% equ 0 (
        echo ✓ 虚拟环境创建成功
    ) else (
        echo ✗ 虚拟环境创建失败
        echo 继续使用系统 Python...
    )
)

:: 激活虚拟环境
if exist "venv\Scripts\activate.bat" (
    call venv\Scripts\activate.bat
)

:: 安装依赖
echo.
echo [5/5] 安装依赖...
echo.
echo 正在安装:
echo   - fastapi (Web 框架)
echo   - uvicorn (ASGI 服务器)
echo.

:: 使用国内镜像源加速
pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple --trusted-host pypi.tuna.tsinghua.edu.cn

if %errorlevel% equ 0 (
    echo.
    echo ✓ 依赖安装成功
) else (
    echo.
    echo 尝试使用默认源安装...
    pip install -r requirements.txt
    if %errorlevel% equ 0 (
        echo ✓ 依赖安装成功
    ) else (
        echo ✗ 依赖安装失败
        echo.
        echo 请尝试手动安装:
        echo   pip install fastapi uvicorn
        echo.
        pause
        exit /b 1
    )
)

:: 配置路径
echo.
echo 配置系统...
set CURRENT_DIR=%~dp0
set CURRENT_DIR=%CURRENT_DIR:~0,-1%
set MARKDOWN_DIR=%CURRENT_DIR%\markdown_files

echo MARKDOWN_BASE_DIR=%MARKDOWN_DIR%> .env
echo HOST=0.0.0.0>> .env
echo PORT=8000>> .env
echo DEBUG=true>> .env

:: 创建测试文件
if not exist "%MARKDOWN_DIR%\test.md" (
    echo # 测试文档> "%MARKDOWN_DIR%\test.md"
    echo.>> "%MARKDOWN_DIR%\test.md"
    echo 这是一个测试文件。>> "%MARKDOWN_DIR%\test.md"
)

:: 安装完成
echo.
echo ==========================================
echo   安装完成！
echo ==========================================
echo.
echo 安装信息:
echo   Python 版本: %PYTHON_VERSION%
echo   虚拟环境: %CD%\venv
echo   基础目录: %MARKDOWN_DIR%
echo.
echo 启动方式:
echo   方式 1: 双击 start.bat
echo   方式 2: 双击 start.ps1
echo   方式 3: 命令行运行 python server.py
echo.
echo 访问地址:
echo   http://localhost:8000
echo   http://localhost:8000/docs
echo.
echo ==========================================
echo.

:: 询问是否立即启动
set /p START_NOW="是否立即启动服务? (Y/N): "
if /i "%START_NOW%"=="Y" (
    echo.
    echo 启动服务...
    start.bat
) else (
    echo.
    echo 您可以稍后运行 start.bat 启动服务
)

pause
endlocal
