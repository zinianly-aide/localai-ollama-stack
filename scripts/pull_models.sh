#!/bin/bash
# 模型拉取脚本
# 从 Ollama 下载推荐的 AI 模型

set -e

echo "==================================="
echo "  Pulling Ollama Models"
echo "==================================="
echo ""

# 检查 Docker 是否运行
if ! docker info &> /dev/null; then
  echo "Error: Docker is not running. Please start Docker first."
  exit 1
fi

# 检查容器是否运行
if ! docker ps | grep -q ollama; then
  echo "Starting ollama container..."
  docker-compose up -d ollama
  sleep 5
fi

# 模型列表
MODELS=(
  "qwen2.5:7b"
  "llama3.1:8b"
  "deepseek-r1:7b"
)

echo "Will pull the following models:"
for model in "${MODELS[@]}"; do
  echo "  - $model"
done
echo ""

# 拉取模型
for model in "${MODELS[@]}"; do
  echo "Pulling $model..."
  docker-compose exec -T ollama ollama pull "$model"
  echo "✓ $model pulled successfully"
  echo ""
done

echo "==================================="
echo "  All models pulled successfully!"
echo "==================================="
echo ""

# 列出已安装的模型
echo "Installed models:"
docker-compose exec ollama ollama list
echo ""

echo "You can now use the models via LocalAI API:"
echo "  curl http://localhost:8080/v1/chat/completions ..."
echo ""
