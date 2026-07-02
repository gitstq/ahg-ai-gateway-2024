#!/bin/bash
# ============================================================
# 蓝鹰AI网关 (BlueEagle AI Gateway) - curl 调用示例
# ============================================================
# 官网: https://ahg.codes
# ============================================================

API_KEY="YOUR_API_KEY"  # 替换为你的API Key
BASE_URL="https://ahg.codes/v1"

echo "============================================================"
echo "蓝鹰AI网关 curl 调用示例 | BlueEagle AI Gateway Demo"
echo "============================================================"
echo ""

# ============ GPT-4o 调用 ============
echo ">>> [GPT-4o] Basic Chat Completion"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello, BlueEagle!"}
    ]
  }' | python3 -m json.tool 2>/dev/null || echo "(Install jq or python for pretty output)"
echo ""

# ============ Claude 3.5 Sonnet 调用 ============
echo ">>> [Claude 3.5 Sonnet] Chat Completion"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "claude-3-5-sonnet-20241022",
    "messages": [
      {"role": "user", "content": "What is an AI gateway?"}
    ]
  }' | python3 -m json.tool 2>/dev/null
echo ""

# ============ Gemini 2.5 Pro 调用 ============
echo ">>> [Gemini 2.5 Pro] Chat Completion"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gemini-2.5-pro",
    "messages": [
      {"role": "user", "content": "Explain API routing."}
    ]
  }' | python3 -m json.tool 2>/dev/null
echo ""

# ============ 流式输出 (Streaming) ============
echo ">>> [Streaming] GPT-4o Stream Response"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "Say hello in 5 languages"}
    ],
    "stream": true
  }'
echo ""
echo ""

# ============ 查看模型列表 ============
echo ">>> [Models] Available Models"
curl -s "${BASE_URL}/models" \
  -H "Authorization: Bearer ${API_KEY}" | python3 -m json.tool 2>/dev/null
echo ""

echo "============================================================"
echo "Done! Visit https://ahg.codes for more information."
echo "============================================================"
