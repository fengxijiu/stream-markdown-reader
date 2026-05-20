"""
远程 Markdown 流式阅读器 - 后端服务
基于 FastAPI + SSE 实现流式传输
支持文件夹和文件的树形展示

用法:
  python server.py
  
配置:
  修改 .env 文件中的 MARKDOWN_BASE_DIR 指定要访问的目录
"""

import os
from pathlib import Path

# 从 .env 文件读取配置
def load_env_config():
    """读取 .env 配置文件，处理 BOM 编码问题"""
    config = {}
    env_path = Path(__file__).parent / ".env"
    
    if not env_path.exists():
        return config
    
    with open(env_path, 'r', encoding='utf-8-sig') as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith('#') and '=' in line:
                key, value = line.split('=', 1)
                config[key.strip()] = value.strip()
    
    return config

_config = load_env_config()

# 获取基础目录
BASE_DIR = Path(_config.get("MARKDOWN_BASE_DIR") or os.getcwd()).resolve()

# 获取服务器配置
HOST = _config.get("HOST", "0.0.0.0")
PORT = int(_config.get("PORT", "8000"))

from fastapi import FastAPI, HTTPException
from fastapi.responses import StreamingResponse, HTMLResponse
from fastapi.middleware.cors import CORSMiddleware
import asyncio
from typing import Optional, List, Dict, Any
from datetime import datetime

app = FastAPI(
    title="远程 Markdown 流式阅读器",
    description="基于 SSE 的流式 Markdown 文件阅读服务",
    version="1.0.0"
)

# 配置 CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # 生产环境应限制为具体域名
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


def safe_resolve_path(relative_path: str) -> Path:
    """
    安全路径解析，防止目录穿越攻击
    支持 Windows 和 Linux/macOS 路径
    
    Args:
        relative_path: 相对路径（支持 / 和 \\ 分隔符）
        
    Returns:
        解析后的安全路径
        
    Raises:
        HTTPException: 路径不安全或文件不存在
    """
    # 统一路径分隔符（将反斜杠转换为正斜杠）
    normalized_path = relative_path.replace('\\', '/')
    
    # 移除路径开头的 / 和 ..
    normalized_path = normalized_path.lstrip('/')
    
    # 使用 Path 处理路径（自动处理平台差异）
    try:
        # 构建完整路径
        target = (BASE_DIR / normalized_path).resolve()
    except Exception as e:
        raise HTTPException(
            status_code=400,
            detail=f"路径格式错误：{str(e)}"
        )
    
    # 检查是否在允许的目录内
    # 使用 os.path.commonpath 进行跨平台比较
    try:
        base_str = str(BASE_DIR).lower()
        target_str = str(target).lower()
        
        # Windows 路径比较（不区分大小写）
        if os.name == 'nt':
            if not target_str.startswith(base_str):
                raise HTTPException(
                    status_code=403, 
                    detail="访问被拒绝：路径超出允许范围"
                )
        # Linux/macOS 路径比较（区分大小写）
        else:
            if not str(target).startswith(str(BASE_DIR)):
                raise HTTPException(
                    status_code=403, 
                    detail="访问被拒绝：路径超出允许范围"
                )
    except ValueError:
        raise HTTPException(
            status_code=403, 
            detail="访问被拒绝：路径比较失败"
        )
    
    # 检查文件是否存在
    if not target.exists():
        raise HTTPException(
            status_code=404, 
            detail=f"文件不存在：{relative_path}"
        )
    
    # 检查是否为文件
    if not target.is_file():
        raise HTTPException(
            status_code=400, 
            detail="请求的路径不是文件"
        )
    
    # 检查文件类型
    allowed_extensions = [".md", ".markdown", ".txt"]
    if target.suffix.lower() not in allowed_extensions:
        raise HTTPException(
            status_code=400, 
            detail=f"仅允许读取以下文件类型：{', '.join(allowed_extensions)}"
        )
    
    return target


def encode_sse_data(text: str) -> str:
    """
    将文本编码为 SSE 格式
    
    Args:
        text: 要编码的文本
        
    Returns:
        SSE 格式的字符串
    """
    lines = text.splitlines(keepends=True)
    
    if not lines:
        return "data: \n\n"
    
    result = ""
    for line in lines:
        # 移除行末的换行符，SSE 自己处理换行
        clean_line = line.rstrip('\r\n')
        result += f"data: {clean_line}\n"
    
    result += "\n"
    return result


async def stream_file_content(file_path: Path, chunk_size: int = 1024):
    """
    异步流式读取文件内容
    
    Args:
        file_path: 文件路径
        chunk_size: 每次读取的块大小
        
    Yields:
        SSE 格式的数据块
    """
    try:
        with open(file_path, "r", encoding="utf-8") as f:
            while True:
                chunk = f.read(chunk_size)
                
                if not chunk:
                    break
                
                # 编码为 SSE 格式
                yield encode_sse_data(chunk)
                
                # 控制推送速度，模拟流式效果
                await asyncio.sleep(0.02)
        
        # 发送完成事件
        yield "event: done\ndata: [DONE]\n\n"
        
    except Exception as e:
        # 发送错误事件
        error_msg = f"读取文件时发生错误：{str(e)}"
        yield f"event: error\ndata: {error_msg}\n\n"


def get_directory_tree(path: Path, relative_to: Path = None) -> Dict[str, Any]:
    """
    递归获取目录树结构
    
    Args:
        path: 目录路径
        relative_to: 相对路径基准目录
        
    Returns:
        目录树结构字典
    """
    if relative_to is None:
        relative_to = BASE_DIR
    
    try:
        stat = path.stat()
        relative_path = str(path.relative_to(relative_to)) if path != relative_to else ""
        
        item = {
            "name": path.name,
            "path": relative_path,
            "absolute_path": str(path),
            "modified": datetime.fromtimestamp(stat.st_mtime).isoformat(),
        }
        
        if path.is_dir():
            item["type"] = "folder"
            item["children"] = []
            
            # 获取子项并排序（文件夹在前，文件在后）
            try:
                entries = list(path.iterdir())
                folders = sorted([e for e in entries if e.is_dir()], key=lambda x: x.name.lower())
                files = sorted([e for e in entries if e.is_file()], key=lambda x: x.name.lower())
                
                for entry in folders:
                    item["children"].append(get_directory_tree(entry, relative_to))
                
                for entry in files:
                    if entry.suffix.lower() in [".md", ".markdown", ".txt"]:
                        item["children"].append(get_directory_tree(entry, relative_to))
                        
            except PermissionError:
                item["error"] = "权限不足"
        else:
            item["type"] = "file"
            item["size"] = stat.st_size
            item["extension"] = path.suffix
        
        return item
        
    except Exception as e:
        return {
            "name": path.name,
            "path": str(path.relative_to(relative_to)) if relative_to else str(path),
            "type": "error",
            "error": str(e)
        }


@app.get("/", response_class=HTMLResponse)
async def root():
    """返回前端页面"""
    html_file = Path(__file__).parent.parent / "frontend" / "index.html"
    
    if html_file.exists():
        with open(html_file, "r", encoding="utf-8") as f:
            return HTMLResponse(content=f.read())
    
    return HTMLResponse(content="""
    <html>
        <body>
            <h1>远程 Markdown 流式阅读器</h1>
            <p>前端页面未找到，请访问 <a href="/docs">API 文档</a></p>
        </body>
    </html>
    """)


@app.get("/api/markdown/stream")
async def stream_markdown(path: str):
    """
    流式读取 Markdown 文件
    
    Args:
        path: 文件相对路径
        
    Returns:
        SSE 流式响应
    """
    file_path = safe_resolve_path(path)
    
    return StreamingResponse(
        stream_file_content(file_path),
        media_type="text/event-stream",
        headers={
            "Cache-Control": "no-cache",
            "Connection": "keep-alive",
            "X-Accel-Buffering": "no",  # 禁用 Nginx 缓冲
        },
    )


@app.get("/api/markdown/tree")
async def get_file_tree():
    """
    获取文件目录树结构
    
    Returns:
        目录树结构
    """
    try:
        if not BASE_DIR.exists():
            return {
                "status": "error",
                "message": f"基础目录不存在：{BASE_DIR}",
                "base_dir": str(BASE_DIR)
            }
        
        tree = get_directory_tree(BASE_DIR)
        
        return {
            "status": "success",
            "base_dir": str(BASE_DIR),
            "tree": tree
        }
        
    except Exception as e:
        raise HTTPException(
            status_code=500,
            detail=f"读取目录树失败：{str(e)}"
        )


@app.get("/api/markdown/list")
async def list_markdown_files():
    """
    列出所有可用的 Markdown 文件（扁平列表）
    
    Returns:
        文件列表
    """
    files = []
    
    try:
        for path in BASE_DIR.rglob("*"):
            if path.is_file() and path.suffix.lower() in [".md", ".markdown", ".txt"]:
                # 返回相对路径和绝对路径
                relative_path = str(path.relative_to(BASE_DIR))
                files.append({
                    "name": path.name,
                    "path": relative_path,
                    "absolute_path": str(path),
                    "size": path.stat().st_size,
                    "modified": datetime.fromtimestamp(path.stat().st_mtime).isoformat()
                })
        
        # 按名称排序
        files.sort(key=lambda x: x["name"].lower())
        
        return {
            "status": "success",
            "base_dir": str(BASE_DIR),
            "total": len(files),
            "files": files
        }
        
    except Exception as e:
        raise HTTPException(
            status_code=500,
            detail=f"读取文件列表失败：{str(e)}"
        )


@app.get("/api/health")
async def health_check():
    """健康检查接口"""
    return {
        "status": "healthy",
        "base_dir": str(BASE_DIR),
        "base_dir_exists": BASE_DIR.exists(),
        "base_dir_is_dir": BASE_DIR.is_dir() if BASE_DIR.exists() else False
    }


@app.get("/api/file/info")
async def get_file_info(path: str):
    """
    获取文件信息
    
    Args:
        path: 文件相对路径
        
    Returns:
        文件信息
    """
    file_path = safe_resolve_path(path)
    
    stat = file_path.stat()
    
    return {
        "status": "success",
        "name": file_path.name,
        "path": path,
        "absolute_path": str(file_path),
        "size": stat.st_size,
        "size_human": format_file_size(stat.st_size),
        "modified": datetime.fromtimestamp(stat.st_mtime).isoformat(),
        "created": datetime.fromtimestamp(stat.st_ctime).isoformat()
    }


def format_file_size(size_bytes: int) -> str:
    """格式化文件大小"""
    for unit in ['B', 'KB', 'MB', 'GB']:
        if size_bytes < 1024.0:
            return f"{size_bytes:.2f} {unit}"
        size_bytes /= 1024.0
    return f"{size_bytes:.2f} TB"


if __name__ == "__main__":
    import uvicorn
    import sys
    
    # 确保基础目录存在
    BASE_DIR.mkdir(parents=True, exist_ok=True)
    
    print("=" * 50)
    print("远程 Markdown 流式阅读器")
    print("=" * 50)
    print(f"基础目录: {BASE_DIR}")
    print(f"目录存在: {BASE_DIR.exists()}")
    print(f"服务地址: http://localhost:{PORT}")
    print(f"API 文档: http://localhost:{PORT}/docs")
    print("=" * 50)
    sys.stdout.flush()
    
    uvicorn.run(
        "server:app",
        host=HOST,
        port=PORT,
        reload=False
    )
