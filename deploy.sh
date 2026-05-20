#!/bin/bash

# 远程 Markdown 流式阅读器 - 部署脚本

set -e

echo "=========================================="
echo "  远程 Markdown 流式阅读器 - 部署脚本"
echo "=========================================="
echo ""

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# 检查 Python 版本
check_python() {
    if command -v python3 &> /dev/null; then
        PYTHON_VERSION=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
        echo -e "${GREEN}✓${NC} 检测到 Python $PYTHON_VERSION"
        
        # 检查版本是否 >= 3.8
        if python3 -c 'import sys; exit(0 if sys.version_info >= (3, 8) else 1)'; then
            echo -e "${GREEN}✓${NC} Python 版本符合要求"
        else
            echo -e "${RED}✗${NC} 需要 Python 3.8 或更高版本"
            exit 1
        fi
    else
        echo -e "${RED}✗${NC} 未检测到 Python，请先安装 Python 3.8+"
        exit 1
    fi
}

# 检查 pip
check_pip() {
    if command -v pip3 &> /dev/null; then
        echo -e "${GREEN}✓${NC} 检测到 pip3"
    else
        echo -e "${RED}✗${NC} 未检测到 pip3，请先安装 pip"
        exit 1
    fi
}

# 安装依赖
install_dependencies() {
    echo ""
    echo "正在安装依赖..."
    cd backend
    
    if pip3 install -r requirements.txt; then
        echo -e "${GREEN}✓${NC} 依赖安装成功"
    else
        echo -e "${RED}✗${NC} 依赖安装失败"
        exit 1
    fi
    
    cd ..
}

# 创建 Markdown 文件目录
create_markdown_dir() {
    echo ""
    echo "创建 Markdown 文件目录..."
    
    if [ ! -d "markdown_files" ]; then
        mkdir -p markdown_files
        echo -e "${GREEN}✓${NC} 创建目录: markdown_files"
    else
        echo -e "${YELLOW}!${NC} 目录已存在: markdown_files"
    fi
    
    # 复制示例文件
    if [ ! -f "markdown_files/test.md" ]; then
        cp test.md markdown_files/ 2>/dev/null || echo "# 示例文档" > markdown_files/test.md
        echo -e "${GREEN}✓${NC} 创建示例文件: markdown_files/test.md"
    fi
}

# 测试服务器
test_server() {
    echo ""
    echo "测试服务器启动..."
    
    cd backend
    
    # 在后台启动服务器
    python3 server.py &
    SERVER_PID=$!
    
    # 等待服务器启动
    sleep 3
    
    # 测试健康检查接口
    if curl -s http://localhost:8000/api/health > /dev/null; then
        echo -e "${GREEN}✓${NC} 服务器启动成功"
        
        # 测试文件列表接口
        if curl -s http://localhost:8000/api/markdown/list > /dev/null; then
            echo -e "${GREEN}✓${NC} API 接口正常"
        fi
    else
        echo -e "${RED}✗${NC} 服务器启动失败"
    fi
    
    # 停止服务器
    kill $SERVER_PID 2>/dev/null || true
    
    cd ..
}

# 显示使用说明
show_usage() {
    echo ""
    echo "=========================================="
    echo "  部署完成！"
    echo "=========================================="
    echo ""
    echo "启动服务器："
    echo "  cd backend"
    echo "  python server.py"
    echo ""
    echo "或者使用 uvicorn："
    echo "  uvicorn server:app --reload --port 8000"
    echo ""
    echo "访问地址："
    echo "  http://localhost:8000"
    echo ""
    echo "API 文档："
    echo "  http://localhost:8000/docs"
    echo ""
    echo "将 Markdown 文件放入目录："
    echo "  markdown_files/"
    echo ""
    echo "=========================================="
}

# Docker 部署
deploy_docker() {
    echo ""
    echo "使用 Docker 部署..."
    
    if command -v docker-compose &> /dev/null; then
        docker-compose up -d
        echo -e "${GREEN}✓${NC} Docker 容器已启动"
    elif command -v docker &> /dev/null; then
        docker compose up -d
        echo -e "${GREEN}✓${NC} Docker 容器已启动"
    else
        echo -e "${RED}✗${NC} 未检测到 Docker 或 docker-compose"
        exit 1
    fi
}

# 主函数
main() {
    echo "请选择部署方式："
    echo "1) 本地部署（推荐）"
    echo "2) Docker 部署"
    echo "3) 仅检查环境"
    echo ""
    read -p "请输入选择 (1-3): " choice
    
    case $choice in
        1)
            echo ""
            echo "开始本地部署..."
            check_python
            check_pip
            install_dependencies
            create_markdown_dir
            test_server
            show_usage
            ;;
        2)
            echo ""
            echo "开始 Docker 部署..."
            deploy_docker
            echo ""
            echo "访问地址: http://localhost:80"
            echo "API 文档: http://localhost:8000/docs"
            ;;
        3)
            echo ""
            echo "检查环境..."
            check_python
            check_pip
            echo ""
            echo -e "${GREEN}✓${NC} 环境检查完成"
            ;;
        *)
            echo -e "${RED}✗${NC} 无效的选择"
            exit 1
            ;;
    esac
}

# 运行主函数
main
