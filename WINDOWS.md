# Windows 安装指南

本文档介绍如何在 Windows 系统上安装和运行远程 Markdown 流式阅读器。

## 📋 系统要求

- Windows 10 或更高版本
- Python 3.8 或更高版本
- 至少 100MB 可用磁盘空间

## 🚀 快速安装（3 步完成）

### 步骤 1: 安装 Python

1. 访问 [Python 官网](https://www.python.org/downloads/)
2. 下载 Python 3.8+ 版本
3. 运行安装程序，**重要**：勾选 "Add Python to PATH"
4. 点击 "Install Now"

验证安装：
```cmd
python --version
```

应该显示类似：`Python 3.11.x`

### 步骤 2: 下载项目

方式 A：使用 Git（推荐）
```cmd
git clone <repository-url>
cd stream-markdown-reader
```

方式 B：直接下载
1. 下载项目 ZIP 压缩包
2. 解压到任意目录
3. 进入项目目录

### 步骤 3: 安装并启动

**最简单的方式：双击 `install.bat`**

这个脚本会自动：
- 检查 Python 安装
- 创建虚拟环境
- 安装所有依赖
- 配置路径
- 询问是否立即启动

**其他启动方式：**

方式 1：双击 `start.bat`
方式 2：右键 `start.ps1` -> "使用 PowerShell 运行"
方式 3：命令行启动（见下方）

## 🎯 首次运行

首次运行会自动：
1. 创建 Python 虚拟环境
2. 安装所需依赖
3. 配置路径
4. 启动服务器

启动成功后，打开浏览器访问：
- http://localhost:8000 - 主页面
- http://localhost:8000/docs - API 文档

## 📁 目录结构

```
stream-markdown-reader/
├── install.bat          # Windows 安装脚本（首次使用）
├── start.bat            # Windows 批处理启动脚本
├── start.ps1            # PowerShell 启动脚本
├── start.sh             # Linux/macOS 启动脚本
├── uninstall.bat        # Windows 卸载脚本
├── backend/
│   ├── server.py        # 后端服务（跨平台）
│   ├── requirements.txt
│   ├── .env             # 配置文件（自动生成）
│   └── venv/            # 虚拟环境（自动生成）
├── frontend/
│   └── index.html       # 前端页面
├── markdown_files/      # Markdown 文件目录
│   └── test.md
├── WINDOWS.md           # Windows 安装指南（本文档）
├── README.md            # 完整文档
└── USAGE.md             # 使用说明
```

## ⚙️ 配置说明

### 自动配置

启动脚本会自动：
- 检测项目目录
- 配置绝对路径
- 创建必要的目录

### 手动配置

如需修改配置，编辑 `backend/.env` 文件：

```ini
# Markdown 文件目录（使用绝对路径）
MARKDOWN_BASE_DIR=C:\your\custom\path

# 服务器配置
HOST=0.0.0.0
PORT=8000

# 调试模式
DEBUG=true
```

## 🔧 常见问题

### Q1: 提示 "python 不是内部或外部命令"

**原因**：Python 未正确安装或未添加到 PATH

**解决**：
1. 重新安装 Python
2. 安装时勾选 "Add Python to PATH"
3. 或手动添加 Python 到系统环境变量

### Q2: 提示 "无法加载文件 start.ps1"

**原因**：PowerShell 执行策略限制

**解决**：
```powershell
# 以管理员身份运行 PowerShell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Q3: 依赖安装失败

**原因**：网络问题或 pip 版本过旧

**解决**：
```cmd
# 升级 pip
python -m pip install --upgrade pip

# 使用国内镜像源
pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple
```

### Q4: 端口 8000 被占用

**原因**：其他程序占用了 8000 端口

**解决**：

方式 1：修改端口
编辑 `backend/.env`，修改：
```ini
PORT=8080
```

方式 2：查找并关闭占用端口的程序
```cmd
netstat -ano | findstr :8000
taskkill /PID <进程ID> /F
```

### Q5: 文件树显示为空

**原因**：路径配置不正确

**解决**：
1. 检查 `backend/.env` 中的路径
2. 确保路径使用反斜杠 `\` 或双反斜杠 `\\`
3. 重启服务

### Q6: 中文路径或文件名乱码

**原因**：编码问题

**解决**：
1. 确保文件使用 UTF-8 编码
2. 启动脚本已自动设置 UTF-8 编码
3. 如果仍有问题，检查文件保存时的编码

## 🛠️ 高级配置

### 使用虚拟环境（已自动创建）

启动脚本会自动创建和使用虚拟环境。如需手动管理：

```cmd
# 创建虚拟环境
python -m venv venv

# 激活虚拟环境
venv\Scripts\activate.bat

# 安装依赖
pip install -r requirements.txt

# 运行服务
python server.py

# 退出虚拟环境
deactivate
```

### 添加更多文件

将 `.md`、`.markdown` 或 `.txt` 文件放入 `markdown_files/` 目录：

```cmd
# 创建子目录
mkdir markdown_files\my-docs

# 复制文件
copy C:\path\to\your\file.md markdown_files\my-docs\
```

刷新浏览器即可看到新文件。

### 配置防火墙

如果需要从其他设备访问：

1. 打开 Windows Defender 防火墙
2. 点击 "允许应用或功能通过防火墙"
3. 点击 "更改设置"
4. 找到 Python，勾选 "专用" 和 "公用"

或使用命令行：
```cmd
netsh advfirewall firewall add rule name="Markdown Reader" dir=in action=allow protocol=TCP localport=8000
```

### 开机自启动

创建快捷方式到启动文件夹：

1. 按 `Win + R`，输入 `shell:startup`
2. 创建 `start.bat` 的快捷方式
3. 将快捷方式拖入启动文件夹

## 📦 使用 Docker（可选）

如果已安装 Docker Desktop：

```cmd
# 启动服务
docker-compose up -d

# 查看日志
docker-compose logs -f

# 停止服务
docker-compose down
```

## 🔍 日志查看

### 实时查看日志

服务运行时，日志会直接显示在命令行窗口。

### 保存日志

```cmd
python server.py > log.txt 2>&1
```

## 📊 性能优化

### 大文件处理

如果处理大文件，可以调整块大小。编辑 `backend/server.py`：

```python
chunk_size = 2048  # 默认 1024，增大可减少请求次数
```

### 并发连接

默认支持多个并发连接。如需调整，修改 `server.py`：

```python
uvicorn.run(
    "server:app",
    host="0.0.0.0",
    port=8000,
    workers=4  # 增加工作进程数
)
```

## 🆘 获取帮助

如果遇到其他问题：

1. 查看 [README.md](README.md) 完整文档
2. 查看 [USAGE.md](USAGE.md) 使用说明
3. 访问 http://localhost:8000/docs 查看 API 文档

## ✅ 验证安装

运行以下命令验证安装是否成功：

```cmd
# 检查服务状态
curl http://localhost:8000/api/health

# 应该返回类似：
# {"status":"healthy","base_dir":"...","base_dir_exists":true,"base_dir_is_dir":true}
```

## 🎉 完成

安装完成后，您可以：

1. 在浏览器中访问 http://localhost:8000
2. 从左侧文件树中选择文件
3. 实时查看 Markdown 渲染效果

祝您使用愉快！
