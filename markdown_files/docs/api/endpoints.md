# API 文档

## 基础信息

- **Base URL**: `http://localhost:8000`
- **协议**: HTTP/1.1
- **格式**: JSON / SSE

## 接口列表

### 1. 流式读取文件

**端点**: `GET /api/markdown/stream`

**描述**: 流式读取 Markdown 文件内容

**参数**:

| 参数 | 类型 | 必填 | 描述 |
|------|------|------|------|
| path | string | 是 | 文件相对路径 |

**响应**: SSE 流

**示例**:

```bash
curl -N "http://localhost:8000/api/markdown/stream?path=test.md"
```

### 2. 获取文件树

**端点**: `GET /api/markdown/tree`

**描述**: 获取完整的目录树结构

**参数**: 无

**响应**:

```json
{
  "status": "success",
  "base_dir": "/absolute/path/to/markdown_files",
  "tree": {
    "name": "markdown_files",
    "type": "folder",
    "path": "",
    "absolute_path": "/absolute/path/to/markdown_files",
    "children": [...]
  }
}
```

**示例**:

```bash
curl "http://localhost:8000/api/markdown/tree"
```

### 3. 获取文件列表

**端点**: `GET /api/markdown/list`

**描述**: 获取所有 Markdown 文件的扁平列表

**参数**: 无

**响应**:

```json
{
  "status": "success",
  "base_dir": "/absolute/path/to/markdown_files",
  "total": 5,
  "files": [
    {
      "name": "test.md",
      "path": "test.md",
      "absolute_path": "/absolute/path/to/markdown_files/test.md",
      "size": 1024,
      "modified": "2024-01-01T00:00:00"
    }
  ]
}
```

**示例**:

```bash
curl "http://localhost:8000/api/markdown/list"
```

### 4. 获取文件信息

**端点**: `GET /api/file/info`

**描述**: 获取指定文件的详细信息

**参数**:

| 参数 | 类型 | 必填 | 描述 |
|------|------|------|------|
| path | string | 是 | 文件相对路径 |

**响应**:

```json
{
  "status": "success",
  "name": "test.md",
  "path": "test.md",
  "absolute_path": "/absolute/path/to/markdown_files/test.md",
  "size": 1024,
  "size_human": "1.00 KB",
  "modified": "2024-01-01T00:00:00",
  "created": "2024-01-01T00:00:00"
}
```

**示例**:

```bash
curl "http://localhost:8000/api/file/info?path=test.md"
```

### 5. 健康检查

**端点**: `GET /api/health`

**描述**: 检查服务健康状态

**参数**: 无

**响应**:

```json
{
  "status": "healthy",
  "base_dir": "/absolute/path/to/markdown_files",
  "base_dir_exists": true,
  "base_dir_is_dir": true
}
```

**示例**:

```bash
curl "http://localhost:8000/api/health"
```

## 错误处理

所有接口在发生错误时返回相应的 HTTP 状态码和错误信息：

```json
{
  "detail": "错误描述信息"
}
```

常见状态码：

- `400` - 请求参数错误
- `403` - 访问被拒绝（路径越界）
- `404` - 文件不存在
- `500` - 服务器内部错误

## 安全说明

### 路径验证

所有文件路径都经过严格验证：

- 防止目录穿越攻击（如 `../../etc/passwd`）
- 只允许访问 `MARKDOWN_BASE_DIR` 目录下的文件
- 只允许读取 `.md`、`.markdown`、`.txt` 文件

### XSS 防护

前端使用 DOMPurify 清洗所有渲染的 HTML 内容。
