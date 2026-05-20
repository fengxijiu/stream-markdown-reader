# 🎉 远程 Markdown 流式阅读器 - 使用说明

## ✅ 已完成的更新

### 1. 绝对路径支持
- ✅ 配置文件使用绝对路径: `/workspace/webMark/stream-markdown-reader/markdown_files`
- ✅ 前端显示当前文件的绝对路径
- ✅ API 返回每个文件的绝对路径

### 2. 文件夹树形展示
- ✅ 左侧显示完整的目录树结构
- ✅ 支持文件夹展开/折叠
- ✅ 支持展开全部/折叠全部
- ✅ 点击文件直接读取
- ✅ 文件夹和文件使用不同图标

## 🚀 立即开始

### 方法 1: 使用启动脚本

```bash
cd /workspace/webMark/stream-markdown-reader
./start.sh
```

### 方法 2: 手动启动

```bash
cd /workspace/webMark/stream-markdown-reader/backend
pip install -r requirements.txt
python server.py
```

### 方法 3: 一行命令启动

```bash
cd /workspace/webMark/stream-markdown-reader/backend && pip install -q fastapi uvicorn && python server.py
```

## 📂 项目文件结构

```
/workspace/webMark/stream-markdown-reader/
├── backend/
│   ├── server.py          # 后端服务（已更新：支持文件夹树）
│   ├── requirements.txt   # 依赖
│   ├── .env               # 配置（绝对路径）
│   └── Dockerfile
├── frontend/
│   └── index.html         # 前端（已更新：树形目录）
├── markdown_files/        # 测试文件
│   ├── test.md
│   └── docs/
│       ├── welcome.md
│       ├── guides/
│       │   └── quickstart.md
│       └── api/
│           └── endpoints.md
├── start.sh               # 快速启动
├── deploy.sh              # 部署脚本
├── docker-compose.yml
├── nginx.conf
└── README.md
```

## 🎯 新功能演示

### 文件夹树形浏览

启动后，左侧会显示类似这样的目录树：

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

### 操作方式

1. **展开文件夹** - 点击 📁 图标
2. **折叠文件夹** - 再次点击 📂 图标
3. **展开全部** - 点击右上角 📂 按钮
4. **折叠全部** - 点击右上角 📁 按钮
5. **刷新列表** - 点击右上角 🔄 按钮
6. **读取文件** - 点击任何 📝 文件图标

### 绝对路径显示

右上角状态栏会显示当前文件的绝对路径，例如：

```
绝对路径：/workspace/webMark/stream-markdown-reader/markdown_files/docs/welcome.md
```

## 📡 API 测试

### 获取文件树

```bash
curl http://localhost:8000/api/markdown/tree | python3 -m json.tool
```

### 流式读取文件

```bash
curl -N "http://localhost:8000/api/markdown/stream?path=test.md"
```

### 获取文件列表

```bash
curl http://localhost:8000/api/markdown/list | python3 -m json.tool
```

### 健康检查

```bash
curl http://localhost:8000/api/health | python3 -m json.tool
```

## 🔧 配置说明

### 修改基础目录

编辑 `backend/.env` 文件：

```bash
# 改为你自己的路径
MARKDOWN_BASE_DIR=/your/custom/path
```

### 添加新文件

直接在 `markdown_files/` 目录中添加文件：

```bash
# 创建新目录
mkdir -p /workspace/webMark/stream-markdown-reader/markdown_files/my-project

# 添加文件
echo "# 我的项目" > /workspace/webMark/stream-markdown-reader/markdown_files/my-project/README.md
```

然后刷新页面即可看到新文件。

## 🎨 界面说明

### 左侧面板
- 📁 文件夹（可展开/折叠）
- 📝 Markdown 文件
- 📄 其他文本文件

### 右侧面板
- 顶部：路径输入框和按钮
- 中间：Markdown 渲染区域
- 状态栏：显示绝对路径和字符计数

### 工具按钮
- **📖 读取** - 读取输入框中的文件
- **⏹️ 停止** - 停止当前流式传输
- **展开全部** - 展开所有文件夹
- **折叠全部** - 折叠所有文件夹
- **🔄 刷新** - 重新加载文件树

## 🐛 常见问题

### Q: 文件树显示为空？

A: 检查 `backend/.env` 中的路径是否正确：
```bash
cat backend/.env | grep MARKDOWN_BASE_DIR
```

### Q: 如何读取远程服务器的文件？

A: 使用 SSHFS 挂载：
```bash
sshfs user@remote:/path/to/docs /workspace/webMark/stream-markdown-reader/markdown_files/remote
```

### Q: 支持哪些文件类型？

A: 目前支持：
- `.md` - Markdown 文件
- `.markdown` - Markdown 文件  
- `.txt` - 纯文本文件

## 📊 技术特性

- ✅ SSE 流式传输
- ✅ 树形目录结构
- ✅ 绝对路径访问
- ✅ 路径安全验证
- ✅ XSS 防护
- ✅ 响应式设计
- ✅ 实时状态显示

## 🎓 下一步

1. 添加认证功能
2. 支持文件搜索
3. 支持文件编辑
4. 添加暗色主题
5. 支持导出 PDF

## 💡 提示

- 使用 Chrome/Firefox/Edge 获得最佳体验
- 文件内容会像打字机一样逐字显示
- 大文件会自动分块传输
- 所有路径都经过安全验证

## 📞 获取帮助

查看详细文档：
- `README.md` - 完整文档
- `markdown_files/docs/` - 示例文档
- `http://localhost:8000/docs` - API 文档
