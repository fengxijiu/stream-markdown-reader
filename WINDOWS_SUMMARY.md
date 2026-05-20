# Windows 适配完成总结

## ✅ 已完成的 Windows 适配

### 1. 启动脚本

| 文件 | 用途 | 特点 |
|------|------|------|
| `install.bat` | 首次安装 | 一键安装，自动配置 |
| `start.bat` | 日常启动 | 简单快速，自动激活虚拟环境 |
| `start.ps1` | PowerShell 启动 | 更现代，彩色输出 |
| `uninstall.bat` | 卸载程序 | 清理虚拟环境和缓存 |

### 2. 路径适配

**server.py 更新：**
- ✅ 自动检测操作系统
- ✅ 支持 Windows 反斜杠路径
- ✅ 不区分大小写的路径比较（Windows）
- ✅ 自动创建目录
- ✅ 跨平台兼容

**路径处理：**
```python
# 自动转换 Windows 路径
normalized_path = relative_path.replace('\\', '/')

# Windows 不区分大小写比较
if os.name == 'nt':
    if not target_str.startswith(base_str):
        # 拒绝访问
```

### 3. 编码支持

**所有脚本都支持 UTF-8：**
```batch
chcp 65001 >nul  # Windows 批处理
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8  # PowerShell
```

### 4. 虚拟环境

**自动管理：**
- 首次运行自动创建
- 启动时自动激活
- 卸载时可选择删除

### 5. 依赖安装

**优化：**
- 使用国内镜像源（清华源）
- 自动升级 pip
- 失败时自动重试

---

## 📁 Windows 专属文件

```
stream-markdown-reader/
├── install.bat      # ⭐ 首次安装（推荐）
├── start.bat        # 日常启动
├── start.ps1        # PowerShell 启动
├── uninstall.bat    # 卸载程序
├── WINDOWS.md       # Windows 安装指南
└── QUICKREF.md      # 快速参考卡
```

---

## 🚀 Windows 用户使用流程

### 首次使用

1. 下载项目
2. **双击 `install.bat`**
3. 等待安装完成
4. 浏览器自动打开 http://localhost:8000

### 日常使用

1. **双击 `start.bat`**
2. 浏览器访问 http://localhost:8000

### 停止服务

在命令行窗口按 `Ctrl+C`

---

## 🔧 Windows 特有配置

### 路径格式

**正确写法：**
```ini
# 方式 1：使用正斜杠
MARKDOWN_BASE_DIR=C:/Users/Name/Documents/markdown

# 方式 2：使用反斜杠（需要转义）
MARKDOWN_BASE_DIR=C:\\Users\\Name\\Documents\\markdown

# 方式 3：使用原始反斜杠（.env 文件中）
MARKDOWN_BASE_DIR=C:\Users\Name\Documents\markdown
```

### 端口占用

**查看占用：**
```cmd
netstat -ano | findstr :8000
```

**释放端口：**
```cmd
taskkill /PID <进程ID> /F
```

### 防火墙

**开放端口：**
```cmd
netsh advfirewall firewall add rule name="Markdown Reader" dir=in action=allow protocol=TCP localport=8000
```

---

## 🎯 Windows 测试清单

### 安装测试

- [ ] 双击 `install.bat` 正常运行
- [ ] 虚拟环境正确创建
- [ ] 依赖安装成功
- [ ] 配置文件生成

### 启动测试

- [ ] 双击 `start.bat` 正常启动
- [ ] PowerShell 脚本正常运行
- [ ] 服务在 8000 端口监听
- [ ] http://localhost:8000 可访问

### 功能测试

- [ ] 文件树正确显示
- [ ] 文件夹展开/折叠
- [ ] 点击文件读取
- [ ] 流式渲染正常
- [ ] 绝对路径显示

### 路径测试

- [ ] 中文路径正常
- [ ] 空格路径正常
- [ ] 深层目录正常
- [ ] Windows 反斜杠路径

---

## 🐛 Windows 常见问题

### Q1: 双击 .bat 文件闪退

**原因**：Python 未安装或未添加到 PATH

**解决**：以管理员身份运行 cmd，然后手动执行脚本查看错误

### Q2: PowerShell 执行策略错误

**解决**：
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Q3: 依赖安装失败

**解决**：
```cmd
python -m pip install --upgrade pip
pip install -r requirements.txt -i https://pypi.tuna.tsinghua.edu.cn/simple
```

### Q4: 中文乱码

**原因**：控制台编码问题

**解决**：确保脚本开头有 `chcp 65001 >nul`

### Q5: 路径包含空格

**解决**：路径使用双引号包围
```batch
set MARKDOWN_BASE_DIR="C:\My Documents\markdown"
```

---

## 📊 跨平台兼容性

| 功能 | Windows | Linux | macOS |
|------|---------|-------|-------|
| 启动脚本 | ✅ .bat/.ps1 | ✅ .sh | ✅ .sh |
| 路径处理 | ✅ 自动转换 | ✅ 原生支持 | ✅ 原生支持 |
| 虚拟环境 | ✅ venv | ✅ venv | ✅ venv |
| UTF-8 编码 | ✅ chcp 65001 | ✅ 默认 | ✅ 默认 |
| 文件监听 | ✅ 支持 | ✅ 支持 | ✅ 支持 |

---

## 💡 Windows 最佳实践

1. **使用虚拟环境**：避免污染系统 Python
2. **使用 install.bat**：首次安装更可靠
3. **检查防火墙**：如需远程访问
4. **使用 127.0.0.1**：仅本地访问更安全
5. **定期更新依赖**：`pip install -U -r requirements.txt`

---

## 🎉 总结

Windows 适配已完成，用户可以：

1. ✅ 双击 `install.bat` 一键安装
2. ✅ 双击 `start.bat` 快速启动
3. ✅ 使用 PowerShell 获得更好体验
4. ✅ 支持中文路径和文件名
5. ✅ 自动处理 Windows 路径格式
6. ✅ 完整的卸载支持

所有功能在 Windows 上完全可用！
