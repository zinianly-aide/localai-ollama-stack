# LocalAI + Ollama Stack (Mac / Android / Remote)

> 🚀 **Mac（M 系列）上最优的本地 AI API 底座**
> Ollama 负责模型执行，LocalAI 负责 OpenAI API 兼容
> 支持 Android / Termux / Spring Boot / Node / Agent / MCP

---

## ✨ 项目特点

- ✅ **OpenAI API 100% 兼容**
- ✅ **Mac M 系列 Metal 最优性能（Ollama）**
- ✅ **LocalAI 仅做 API 网关，不跑模型**
- ✅ **Android / Termux 远程直连**
- ✅ **云 / 本地 / NAS / Linux GPU 可扩展**
- ✅ **零侵入替换 OpenAI SDK**

---

## 🧠 架构设计

```text
Android / PC / Agent / Spring Boot
          ↓ OpenAI API
       LocalAI (8080)
          ↓ HTTP
        Ollama (11434)
          ↓ Metal
        Apple Silicon
```

---

## 📦 目录结构

```
localai-ollama-stack/
├── README.md                 # 项目文档
├── docker-compose.yml        # Docker 编排配置
├── localai/
│   ├── models/               # 模型配置文件
│   │   ├── qwen2.5-7b.yaml
│   │   ├── llama3.1-8b.yaml
│   │   └── deepseek-r1-7b.yaml
│   └── config/
│       └── localai.env       # LocalAI 环境变量
├── scripts/
│   ├── install_ollama.sh     # Ollama 安装脚本
│   ├── pull_models.sh        # 模型拉取脚本
│   └── test_openai_api.sh    # API 测试脚本
└── examples/
    ├── curl.http             # cURL 示例
    ├── node-openai.js        # Node.js 示例
    └── springboot.yml        # Spring Boot 配置示例
```

---

## 🚀 快速开始

### 前置要求

- Docker 和 Docker Compose
- Mac M 系列（推荐）或 Linux + GPU
- 8GB+ 内存

### 1. 启动服务

```bash
# 克隆项目
git clone <your-repo>
cd localai-ollama-stack

# 启动服务
docker-compose up -d

# 查看日志
docker-compose logs -f
```

### 2. 拉取模型

```bash
# 拉取所有推荐模型
./scripts/pull_models.sh

# 或手动拉取
docker-compose exec ollama ollama pull qwen2.5:7b
```

---

## 🔌 API 使用

### cURL

```bash
curl http://localhost:8080/v1/chat/completions \
  -H "Content-Type: application/json" \
  -d '{
    "model": "qwen2.5-7b",
    "messages": [{"role": "user", "content": "你好"}]
  }'
```

### Node.js

```javascript
import OpenAI from 'openai';

const openai = new OpenAI({
  baseURL: 'http://localhost:8080/v1',
  apiKey: 'not-needed'
});

const response = await openai.chat.completions.create({
  model: 'qwen2.5-7b',
  messages: [{ role: 'user', content: 'Hello!' }]
});
```

### Spring Boot

```yaml
spring:
  ai:
    openai:
      base-url: http://localhost:8080/v1
      api-key: not-needed
```

---

## 🤖 可用模型

| 模型 | 用途 | 参数量 |
|------|------|--------|
| qwen2.5-7b | 中文对话、代码生成 | 7B |
| llama3.1-8b | 英文通用、指令跟随 | 8B |
| deepseek-r1-7b | 复杂推理、数学证明 | 7B |

---

## 📱 远程访问配置

### Android / Termux 直连

在 Android 设备上，将 API 地址改为 Mac 的 IP：

```bash
export OPENAI_BASE_URL="http://192.168.1.100:8080/v1"
```

### 安全认证

编辑 `localai/config/localai.env`，设置 API Key：

```env
LOCALAI_AUTH_TOKEN=your-secret-token
```

---

## 🔧 配置说明

### 端口映射

| 服务 | 内部端口 | 外部端口 |
|------|----------|----------|
| LocalAI API | 8080 | 8080 |
| Ollama API | 11434 | 11434 |

### 环境变量

见 `localai/config/localai.env`

---

## 🐛 故障排查

### 模型加载失败

```bash
# 检查 Ollama 日志
docker-compose logs ollama

# 检查可用模型
docker-compose exec ollama ollama list
```

### 内存不足

- 使用 3B/1B 小模型
- 限制并发请求数
- 增加 swap 空间

---

## 📄 License

MIT
