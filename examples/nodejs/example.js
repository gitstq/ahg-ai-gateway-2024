/**
 * 蓝鹰AI网关 (BlueEagle AI Gateway) - Node.js 调用示例
 * =======================================================
 *
 * 快速接入所有主流AI模型，仅需修改 baseURL 即可零代码迁移。
 *
 * 官网: https://ahg.codes
 */

import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',      // 替换为你的API Key
  baseURL: 'https://ahg.codes/v1' // 蓝鹰AI网关地址
});

// ============ GPT-4o 示例 ============
async function chatGPT4o() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'system', content: 'You are a helpful assistant.' },
      { role: 'user', content: '介绍一下蓝鹰AI网关的优势' }
    ],
    max_tokens: 1024,
    temperature: 0.7
  });
  console.log(`[GPT-4o] ${response.choices[0].message.content}`);
  console.log(`Tokens used: ${response.usage.total_tokens}`);
}

// ============ Claude 3.5 Sonnet 示例 ============
async function chatClaude() {
  const response = await client.chat.completions.create({
    model: 'claude-3-5-sonnet-20241022',
    messages: [
      { role: 'user', content: 'What is the advantage of using an AI gateway?' }
    ],
    max_tokens: 1024
  });
  console.log(`[Claude 3.5 Sonnet] ${response.choices[0].message.content}`);
}

// ============ Gemini 2.5 Pro 示例 ============
async function chatGemini() {
  const response = await client.chat.completions.create({
    model: 'gemini-2.5-pro',
    messages: [
      { role: 'user', content: 'Explain the concept of API gateway in AI services.' }
    ],
    max_tokens: 1024
  });
  console.log(`[Gemini 2.5 Pro] ${response.choices[0].message.content}`);
}

// ============ 流式输出示例 ============
async function chatStream() {
  process.stdout.write('[Stream Output] ');
  const stream = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'user', content: '写一首关于AI的诗' }
    ],
    stream: true
  });
  for await (const chunk of stream) {
    const content = chunk.choices[0]?.delta?.content;
    if (content) {
      process.stdout.write(content);
    }
  }
  console.log();
}

// ============ 主函数 ============
async function main() {
  console.log('='.repeat(50));
  console.log('蓝鹰AI网关调用示例 | BlueEagle AI Gateway Demo');
  console.log('='.repeat(50));
  console.log();

  await chatGPT4o();
  console.log();
  await chatClaude();
  console.log();
  await chatGemini();
  console.log();
  await chatStream();
}

main().catch(console.error);
