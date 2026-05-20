@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo ==========================================
echo   远程 Markdown 流式阅读器 - Windows 卸载
echo ==========================================
echo.

echo 警告: 此操作将删除以下内容:
echo   - Python 虚拟环境
echo   - 临时文件
echo.
echo 注意: 不会删除以下内容:
echo   - markdown_files/ 目录中的文件
echo   - 项目源代码
echo.

set /p CONFIRM="确认卸载? (Y/N): "
if /i not "%CONFIRM%"=="Y" (
    echo 已取消卸载
    pause
    exit /b 0
)

echo.
echo 开始卸载...

:: 停止可能运行的服务器
echo [1/4] 停止服务器...
taskkill /F /IM python.exe /FI "WINDOWTITLE eq server.py*" >nul 2>&1
echo ✓ 服务器已停止

:: 删除虚拟环境
echo.
echo [2/4] 删除虚拟环境...
cd /d "%~dp0backend"
if exist "venv" (
    rmdir /s /q "venv"
    echo ✓ 虚拟环境已删除
) else (
    echo ✓ 无需删除
)

:: 清理缓存
echo.
echo [3/4] 清理缓存...
if exist "__pycache__" (
    rmdir /s /q "__pycache__"
)
if exist "backend\__pycache__" (
    rmdir /s /q "backend\__pycache__"
)
echo ✓ 缓存已清理

:: 删除配置文件（可选）
echo.
echo [4/4] 清理配置...
if exist "backend\.env" (
    set /p DELETE_ENV="是否删除配置文件 .env? (Y/N): "
    if /i "!DELETE_ENV!"=="Y" (
        del "backend\.env"
        echo ✓ 配置文件已删除
    ) else (
        echo ✓ 保留配置文件
    )
) else (
    echo ✓ 无需清理
)

:: 完成
echo.
echo ==========================================
echo   卸载完成！
echo ==========================================
echo.
echo 以下文件已保留:
echo   - markdown_files/ 目录
echo   - 项目源代码文件
echo.
echo 如需完全删除，请手动删除整个项目目录
echo.
pause
endlocal
