# 测试文档

这是一个用于测试远程 Markdown 流式阅读器的示例文档。

## 基本语法

### 标题

# 一级标题
## 二级标题
### 三级标题
#### 四级标题
##### 五级标题
###### 六级标题

### 段落

这是一个段落。Markdown 会自动将连续的文本行合并为一个段落。

这是另一个段落，用空行分隔。

### 强调

- **粗体文本**：使用 `**文本**` 或 `__文本__`
- *斜体文本*：使用 `*文本*` 或 `_文本_`
- ***粗斜体***：使用 `***文本***`
- ~~删除线~~：使用 `~~文本~~`

### 列表

#### 无序列表

- 第一项
- 第二项
  - 嵌套项目 1
  - 嵌套项目 2
- 第三项

#### 有序列表

1. 第一步
2. 第二步
3. 第三步

### 链接和图片

[这是一个链接](https://www.example.com)

![这是一个图片描述](https://via.placeholder.com/300x200)

### 代码

行内代码：`print("Hello, World!")`

代码块：

```python
def hello_world():
    """这是一个简单的 Python 函数"""
    print("Hello, World!")
    return True

if __name__ == "__main__":
    hello_world()
```

JavaScript 示例：

```javascript
function greet(name) {
    console.log(`Hello, ${name}!`);
}

greet('World');
```

### 引用

> 这是一段引用文本。
> 
> 引用可以跨越多个段落。

> **注意**：引用中可以包含其他 Markdown 元素。

### 表格

| 姓名 | 年龄 | 职业 |
|------|------|------|
| 张三 | 25 | 工程师 |
| 李四 | 30 | 设计师 |
| 王五 | 28 | 产品经理 |

### 水平线

---

### 任务列表

- [x] 已完成的任务
- [ ] 未完成的任务
- [ ] 另一个任务

## 高级语法

### 脚注

这是一个带有脚注的句子[^1]。

[^1]: 这是脚注的内容。

### 定义列表

术语 1
: 这是术语 1 的定义

术语 2
: 这是术语 2 的定义

### 数学公式

行内公式：$E = mc^2$

块级公式：
$$
\sum_{i=1}^{n} i = \frac{n(n+1)}{2}
$$

## 实际应用示例

### API 文档

#### 获取用户信息

```
GET /api/users/{id}
```

**参数**

| 参数 | 类型 | 必填 | 描述 |
|------|------|------|------|
| id | integer | 是 | 用户 ID |

**响应**

```json
{
  "id": 1,
  "name": "张三",
  "email": "zhangsan@example.com",
  "created_at": "2024-01-01T00:00:00Z"
}
```

### 配置文件示例

```yaml
# config.yaml
server:
  host: 0.0.0.0
  port: 8000
  debug: true

database:
  url: postgresql://user:password@localhost/dbname
  pool_size: 10

logging:
  level: INFO
  format: "%(asctime)s - %(name)s - %(levelname)s - %(message)s"
```

### 命令行示例

```bash
# 安装依赖
pip install fastapi uvicorn

# 启动服务
uvicorn server:app --reload --port 8000

# 测试接口
curl http://localhost:8000/api/health
```

## 注意事项

1. **性能优化**
   - 大文件会分块传输
   - 渲染采用节流机制
   - 建议文件大小不超过 10MB

2. **安全考虑**
   - 路径经过严格验证
   - 只允许读取特定类型的文件
   - HTML 内容经过 XSS 清洗

3. **浏览器兼容性**
   - 需要支持 Server-Sent Events
   - 推荐使用现代浏览器

## 更多资源

- [Markdown 官方文档](https://daringfireball.net/projects/markdown/)
- [CommonMark 规范](https://spec.commonmark.org/)
- [GitHub Flavored Markdown](https://github.github.com/gfm/)

---

*文档最后更新时间：2024 年 1 月*
