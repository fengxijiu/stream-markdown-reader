# Windows 快速参考卡

## 🚀 一键操作

### 首次安装
```
双击 install.bat
```

### 启动服务
```
双击 start.bat
```

### 停止服务
```
按 Ctrl+C
```

### 卸载程序
```
双击 uninstall.bat
```

---

## 📋 命令行速查

### 安装依赖
```cmd
cd backend
pip install -r requirements.txt
```

### 启动服务
```cmd
cd backend
python server.py
```

### 指定端口
```cmd
python server.py --port 8080
```

### 后台运行
```cmd
start /B python server.py > log.txt 2>&1
```

---

## 🔧 常用配置

### 修改端口
编辑 `backend/.env`:
```ini
PORT=8080
```

### 修改文件目录
编辑 `backend/.env`:
```ini
MARKDOWN_BASE_DIR=C:\Users\YourName\Documents\markdown
```

---

## 🌐 访问地址

| 功能 | 地址 |
|------|------|
| 主页面 | http://localhost:8000 |
| API 文档 | http://localhost:8000/docs |
| 健康检查 | http://localhost:8000/api/health |
| 文件树 | http://localhost:8000/api/markdown/tree |

---

## 🔍 故障排查

### 检查 Python
```cmd
python --version
```

### 检查端口占用
```cmd
netstat -ano | findstr :8000
```

### 查看服务日志
```cmd
python server.py 2>&1 | more
```

### 测试 API
```cmd
curl http://localhost:8000/api/health
```

---

## 📁 文件操作

### 添加文件
```cmd
copy file.md markdown_files\
```

### 创建目录
```cmd
mkdir markdown_files\docs
```

### 查看文件列表
```cmd
dir markdown_files /s /b
```

---

## ⚡ PowerShell 快捷方式

### 设置执行策略
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### 运行脚本
```powershell
.\start.ps1
```

### 后台运行
```powershell
Start-Process python -ArgumentList "server.py" -WindowStyle Hidden
```

---

## 🛡️ 安全提示

### 开放防火墙端口
```cmd
netsh advfirewall firewall add rule name="Markdown Reader" dir=in action=allow protocol=TCP localport=8000
```

### 仅本地访问
编辑 `backend/.env`:
```ini
HOST=127.0.0.1
```

---

## 📊 性能优化

### 增加工作进程
编辑 `backend/server.py`:
```python
uvicorn.run(
    "server:app",
    host="0.0.0.0",
    port=8000,
    workers=4
)
```

### 增大块大小
编辑 `backend/server.py`:
```python
chunk_size = 2048  # 默认 1024
```

---

## 🆘 紧急恢复

### 重置配置
```cmd
del backend\.env
install.bat
```

### 重建虚拟环境
```cmd
cd backend
rmdir /s /q venv
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

### 完全重装
```cmd
uninstall.bat
install.bat
```

---

## 📞 获取帮助

- 查看 `WINDOWS.md` - 详细安装指南
- 查看 `README.md` - 完整文档
- 访问 http://localhost:8000/docs - API 文档
