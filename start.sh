#!/bin/bash

# 快速启动脚本

echo "=========================================="
echo "  远程 Markdown 流式阅读器"
echo "=========================================="
echo ""

# 检查 Python
if ! command -v python3 &> /dev/null; then
    echo "错误: 未找到 python3"
    exit 1
fi

echo "✓ Python 版本: $(python3 --version)"

# 进入后端目录
cd backend

# 检查依赖
echo ""
echo "检查依赖..."
python3 -c "import fastapi, uvicorn" 2>/dev/null

if [ $? -ne 0 ]; then
    echo "安装依赖..."
    pip3 install -r requirements.txt
fi

echo "✓ 依赖已就绪"

# 检查 .env 文件
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MARKDOWN_DIR="$SCRIPT_DIR/markdown_files"

if [ ! -f ".env" ]; then
    echo ""
    echo "创建默认配置..."
    cat > .env << EOF
MARKDOWN_BASE_DIR=$MARKDOWN_DIR
HOST=0.0.0.0
PORT=8000
EOF
    echo "✓ 已创建 .env 配置文件"
else
    echo "✓ 使用现有 .env 配置"
fi

# 显示信息
echo ""
echo "=========================================="
echo "  启动信息"
echo "=========================================="
echo ""
echo "服务地址: http://localhost:8000"
echo "API 文档: http://localhost:8000/docs"
echo ""
echo "按 Ctrl+C 停止服务器"
echo ""
echo "=========================================="
echo ""

# 启动服务器
python3 server.py
