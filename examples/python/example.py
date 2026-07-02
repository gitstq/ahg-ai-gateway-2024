"""
蓝鹰AI网关 (BlueEagle AI Gateway) - Python 调用示例
====================================================

快速接入所有主流AI模型，仅需修改 base_url 即可零代码迁移。

官网: https://ahg.codes
文档: https://ahg.codes
"""

from openai import OpenAI

# ============ 基础配置 ============
client = OpenAI(
    api_key="YOUR_API_KEY",  # 替换为你的API Key
    base_url="https://ahg.codes/v1"  # 蓝鹰AI网关地址
)

# ============ GPT-4o 示例 ============
def chat_gpt4o():
    response = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "system", "content": "You are a helpful assistant."},
            {"role": "user", "content": "介绍一下蓝鹰AI网关的优势"}
        ],
        max_tokens=1024,
        temperature=0.7
    )
    print(f"[GPT-4o] {response.choices[0].message.content}")
    print(f"Tokens used: {response.usage.total_tokens}")

# ============ Claude 3.5 Sonnet 示例 ============
def chat_claude():
    response = client.chat.completions.create(
        model="claude-3-5-sonnet-20241022",
        messages=[
            {"role": "user", "content": "What is the advantage of using an AI gateway?"}
        ],
        max_tokens=1024
    )
    print(f"[Claude 3.5 Sonnet] {response.choices[0].message.content}")

# ============ Gemini 2.5 Pro 示例 ============
def chat_gemini():
    response = client.chat.completions.create(
        model="gemini-2.5-pro",
        messages=[
            {"role": "user", "content": "Explain the concept of API gateway in AI services."}
        ],
        max_tokens=1024
    )
    print(f"[Gemini 2.5 Pro] {response.choices[0].message.content}")

# ============ 流式输出示例 ============
def chat_stream():
    print("[Stream Output] ", end="")
    stream = client.chat.completions.create(
        model="gpt-4o",
        messages=[
            {"role": "user", "content": "写一首关于AI的诗"}
        ],
        stream=True
    )
    for chunk in stream:
        if chunk.choices[0].delta.content:
            print(chunk.choices[0].delta.content, end="", flush=True)
    print()

if __name__ == "__main__":
    print("=" * 50)
    print("蓝鹰AI网关调用示例 | BlueEagle AI Gateway Demo")
    print("=" * 50)

    chat_gpt4o()
    print()
    chat_claude()
    print()
    chat_gemini()
    print()
    chat_stream()
