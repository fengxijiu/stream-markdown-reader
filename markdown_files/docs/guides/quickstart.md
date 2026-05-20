# 快速开始指南

## 1. 安装依赖

```bash
cd backend
pip install -r requirements.txt
```

## 2. 启动服务器

```bash
python server.py
```

或者使用 uvicorn：

```bash
uvicorn server:app --reload --port 8000
```

## 3. 访问应用

打开浏览器访问：http://localhost:8000

## 4. 使用文件浏览器

- 左侧显示文件夹树形结构
- 点击文件夹可以展开/折叠
- 点击文件可以实时读取内容
- 右上角显示文件的绝对路径

## 5. 手动输入路径

在顶部输入框中输入文件路径，例如：

- `test.md`
- `docs/welcome.md`
- `docs/guides/quickstart.md`

## 常见问题

### Q: 如何添加更多文件？

将 `.md`、`.markdown` 或 `.txt` 文件放入 `markdown_files/` 目录即可。

### Q: 如何修改基础目录？

编辑 `backend/.env` 文件，修改 `MARKDOWN_BASE_DIR` 变量。

### Q: 支持哪些文件类型？

- `.md` - Markdown 文件
- `.markdown` - Markdown 文件
- `.txt` - 纯文本文件
