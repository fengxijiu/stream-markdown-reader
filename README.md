# 远程 Markdown 流式阅读器

基于 FastAPI + SSE 的流式 Markdown 文件阅读器，支持文件夹树形浏览和绝对路径访问。

## 🌟 新功能

- ✅ **文件夹树形展示** - 左侧显示完整的目录结构
- ✅ **绝对路径显示** - 实时显示当前文件的绝对路径
- ✅ **文件夹展开/折叠** - 支持展开全部、折叠全部
- ✅ **点击选择文件** - 从树形目录直接选择文件

## 📁 项目结构

```
stream-markdown-reader/
├── backend/
│   ├── server.py          # FastAPI 后端服务
│   ├── requirements.txt   # Python 依赖
│   ├── .env               # 环境配置（绝对路径）
│   └── Dockerfile         # Docker 镜像
├── frontend/
│   └── index.html         # 前端页面（树形目录）
├── markdown_files/        # Markdown 文件目录
│   ├── test.md
│   └── docs/
│       ├── welcome.md
│       ├── guides/
│       │   └── quickstart.md
│       └── api/
│           └── endpoints.md
├── docker-compose.yml     # Docker Compose 配置
├── nginx.conf             # Nginx 反向代理配置
├── start.sh               # 快速启动脚本
├── deploy.sh              # 部署脚本
├── README.md              # 项目说明
└── .gitignore             # Git 忽略文件
```

## 🚀 快速开始

### 方式 1：使用启动脚本（最简单）

```bash
cd stream-markdown-reader
./start.sh
```

### 方式 2：手动启动

```bash
# 1. 进入后端目录
cd backend

# 2. 安装依赖
pip install -r requirements.txt

# 3. 启动服务器
python server.py
```

### 方式 3：Docker 部署

```bash
docker-compose up -d
```

## 📖 访问应用

启动后打开浏览器访问：

- **主页面**: http://localhost:8000
- **API 文档**: http://localhost:8000/docs
- **健康检查**: http://localhost:8000/api/health

## 🎯 功能说明

### 文件夹浏览

左侧显示完整的目录树结构：

```
📁 markdown_files
├── 📝 test.md
└── 📁 docs
    ├── 📝 welcome.md
    ├── 📁 guides
    │   └── 📝 quickstart.md
    └── 📁 api
        └── 📝 endpoints.md
```

- 点击 📁 文件夹图标可以展开/折叠
- 点击 📝 文件图标可以读取文件内容
- 右上角显示文件的绝对路径

### 工具栏按钮

- **展开全部** - 展开所有文件夹
- **折叠全部** - 折叠所有文件夹
- **刷新** - 重新加载文件树

### 流式渲染

文件内容会像 ChatGPT 输出一样，逐块实时渲染显示。

## 🔧 配置

### 环境变量（backend/.env）

```bash
# 使用绝对路径
MARKDOWN_BASE_DIR=/workspace/webMark/stream-markdown-reader/markdown_files

# 服务器配置
HOST=0.0.0.0
PORT=8000
```

### 修改基础目录

编辑 `backend/.env` 文件，修改 `MARKDOWN_BASE_DIR` 为你的实际路径。

## 📡 API 接口

### 获取文件树

```bash
GET /api/markdown/tree
```

返回完整的目录树结构，包含：
- 文件夹和文件的层级关系
- 每个节点的绝对路径
- 文件大小和修改时间

### 流式读取文件

```bash
GET /api/markdown/stream?path=<文件路径>
```

返回 SSE 流式响应。

### 获取文件列表

```bash
GET /api/markdown/list
```

返回所有文件的扁平列表。

## 🔒 安全特性

- **路径验证** - 防止目录穿越攻击
- **文件类型限制** - 只允许 .md / .markdown / .txt
- **XSS 防护** - 使用 DOMPurify 清洗 HTML
- **绝对路径显示** - 方便审查和调试

## 🎨 界面特性

- **响应式设计** - 支持桌面和移动设备
- **深色代码块** - 代码高亮显示
- **实时状态** - 显示连接状态和字符计数
- **进度条** - 显示读取进度
- **树形目录** - 清晰的文件层级结构

## 🐛 故障排除

### 文件树为空

检查 `backend/.env` 中的 `MARKDOWN_BASE_DIR` 是否指向正确的目录。

### 无法读取文件

确保文件具有读取权限，并且文件类型是 `.md`、`.markdown` 或 `.txt`。

### SSE 不工作

如果使用 Nginx，确保配置了 `proxy_buffering off;`。

## 📝 添加文件

将 Markdown 文件放入 `markdown_files/` 目录：

```bash
# 创建子目录
mkdir -p markdown_files/my-docs

# 添加文件
echo "# 我的文档" > markdown_files/my-docs/index.md
```

然后刷新页面即可在文件树中看到新文件。

## 🛠️ 技术栈

- **后端**: FastAPI + Python 3.8+
- **传输**: Server-Sent Events (SSE)
- **渲染**: marked.js
- **安全**: DOMPurify
- **样式**: 纯 CSS（无框架）

## 📄 许可证

MIT License

## 🔗 相关链接

- [FastAPI 文档](https://fastapi.tiangolo.com/)
- [marked.js 文档](https://marked.js.org/)
- [DOMPurify 文档](https://github.com/cure53/DOMPurify)
