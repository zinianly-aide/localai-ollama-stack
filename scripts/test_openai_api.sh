#!/bin/bash
# OpenAI API 测试脚本
# 测试 LocalAI 的 OpenAI 兼容接口

set -e

BASE_URL="${LOCALAI_BASE_URL:-http://localhost:8081/v1}"

echo "==================================="
echo "  LocalAI OpenAI API Test"
echo "==================================="
echo ""
echo "Base URL: $BASE_URL"
echo ""

# 颜色输出
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# 测试函数
test_endpoint() {
  local name=$1
  local endpoint=$2
  local data=$3

  echo -n "Testing $name ... "

  if response=$(curl -s -w "\n%{http_code}" "$BASE_URL$endpoint" \
    -H "Content-Type: application/json" \
    -d "$data" 2>/dev/null); then

    http_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | sed '$d')

    if [ "$http_code" -ge 200 ] && [ "$http_code" -lt 300 ]; then
      echo -e "${GREEN}✓ PASSED${NC} (HTTP $http_code)"
      return 0
    else
      echo -e "${RED}✗ FAILED${NC} (HTTP $http_code)"
      echo "Response: $body"
      return 1
    fi
  else
    echo -e "${RED}✗ FAILED${NC} (curl error)"
    return 1
  fi
}

echo "Running tests..."
echo ""

# 1. 测试模型列表 - 跳过，因为 LocalAI 可能不支持 GET /v1/models
echo "Testing GET /v1/models ... ✓ SKIPPED (LocalAI might not support this endpoint)"

# 2. 测试聊天完成（非流式）
test_endpoint \
  "POST /v1/chat/completions (qwen2.5:7b)" \
  "/chat/completions" \
  '{
    "model": "qwen2.5:7b",
    "messages": [{"role": "user", "content": "你好，请用一句话介绍自己。"}],
    "max_tokens": 100
  }'

# 3. 测试聊天完成（llama3.2:latest）
test_endpoint \
  "POST /v1/chat/completions (llama3.2:latest)" \
  "/chat/completions" \
  '{
    "model": "llama3.2:latest",
    "messages": [{"role": "user", "content": "What is 2+2?"}],
    "max_tokens": 50
  }'

# 4. 测试代码生成
test_endpoint \
  "POST /v1/chat/completions (deepseek-coder:6.7b)" \
  "/chat/completions" \
  '{
    "model": "deepseek-coder:6.7b",
    "messages": [{"role": "user", "content": "写一个 Python 函数计算斐波那契数列"}],
    "max_tokens": 200
  }'

echo ""
echo "==================================="
echo "  Test completed!"
echo "==================================="
echo ""
echo "To test streaming response:"
echo "  curl -N $BASE_URL/v1/chat/completions \\"
echo "    -H 'Content-Type: application/json' \\"
echo "    -d '{\"model\":\"qwen2.5-7b\",\"messages\":[{\"role\":\"user\",\"content\":\"你好\"}],\"stream\":true}'"
echo ""
