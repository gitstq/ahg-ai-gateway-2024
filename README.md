<div align="center">

<h1>🦅 蓝鹰AI网关 | BlueEagle AI Gateway</h1>

**全球顶尖大模型统一API网关 — 一站式接入所有主流AI模型，极致性价比**

<p>
  <img src="https://img.shields.io/badge/倍率-0.09x-brightgreen?style=for-the-badge" alt="0.09x Rate" />
  <img src="https://img.shields.io/badge/充值比例-1%3A1-blue?style=for-the-badge" alt="1:1 Rate" />
  <img src="https://img.shields.io/badge/号池-100%25原生官方-orange?style=for-the-badge" alt="Official Pool" />
  <img src="https://img.shields.io/badge/兼容-OpenAI%20API-purple?style=for-the-badge" alt="OpenAI Compatible" />
  <img src="https://img.shields.io/badge/免费测试-注册即送-yellow?style=for-the-badge" alt="Free Trial" />
</p>

<p>
  <b>🌐 官网：</b><a href="https://ahg.codes">ahg.codes</a> &nbsp;|&nbsp;
  <b>💰 仅需官方价格 9%</b> &nbsp;|&nbsp;
  <b>🔄 零代码迁移</b>
</p>

</div>

---

## 🔥 为什么选择蓝鹰AI网关？

### 核心数据，实力说话

| 指标 | 蓝鹰AI网关 | 官方直连 | 其他中转站 |
|------|-----------|---------|-----------|
| **价格倍率** | **0.09x (仅9%)** | 1.0x | 0.3x~0.8x |
| **充值比例** | **1元 = 1美元** | 1美元 = 7.2元 | 1元 = 0.1~0.5美元 |
| **号池质量** | **100%原生官方** | 原生 | 混合/共享 |
| **故障切换** | **毫秒级自动** | 无 | 秒级/手动 |
| **计费方式** | 按量付费 | 按量付费 | 按量/包月 |
| **额度有效期** | **永久有效** | 无限期 | 30天~1年 |

> 💡 **算一笔账**：使用 GPT-4o，官方价格约 $2.5/百万Token。通过蓝鹰AI网关，仅需约 **¥0.225/百万Token**，节省超过 **91%** 的费用。

---

## ✨ 核心优势

### 💰 极致性价比 — 0.09x 倍率
- 仅为官方定价的 **9%**，行业最低倍率
- 充 **1元人民币 = 1美元官方额度**
- 额度 **永久有效，不清零**
- 用多少付多少，无最低消费、无隐藏费用

### 🔒 原生官方号池 — 100% 纯正
- **零掺假**：全部使用官方原生API Key
- **零共享**：独立号池，不与其他用户共享
- **零二次中转**：直连官方服务器，无中间环节
- 响应速度与官方完全一致

### ⚡ 多账号智能负载均衡
- 多Key智能轮询，自动分配最优节点
- **毫秒级自动故障切换**，单个Key异常零感知
- 高并发场景下稳定可靠
- 全天候监控，异常自动告警

### 🔧 零代码迁移 — OpenAI 完全兼容
- API格式 100% 兼容 OpenAI 接口规范
- 只需修改 `base_url`，无需改动任何业务代码
- 支持所有主流编程语言和框架
- 已有 OpenAI SDK 的项目，3分钟完成迁移

### 🎁 注册即送测试额度
- 免费体验，零风险测试
- 体验原生 GPT-4o / Claude 3.5 / Gemini 的强大能力
- 无需绑定信用卡

---

## 📋 支持模型列表

| 模型厂商 | 支持模型 | 状态 |
|---------|---------|------|
| **OpenAI** | GPT-4o, GPT-4o-mini, GPT-4-Turbo, GPT-3.5-Turbo, o1, o1-mini, o3-mini | ✅ 已支持 |
| **Anthropic** | Claude 4 Sonnet, Claude 3.5 Sonnet, Claude 3 Opus, Claude 3 Haiku | ✅ 已支持 |
| **Google** | Gemini 2.5 Pro, Gemini 2.0 Flash, Gemini 1.5 Pro, Gemini 1.5 Flash | ✅ 已支持 |
| **Antigravity** | Antigravity 全系列 | ✅ 已支持 |
| **DeepSeek** | DeepSeek-V3, DeepSeek-R1 | 🔜 即将支持 |
| **通义千问** | Qwen-Max, Qwen-Plus, Qwen-Turbo | 🔜 即将支持 |
| **Meta Llama** | Llama 3, Llama 3.1, Llama 3.2 | 🔜 即将支持 |

> 🚀 更多模型持续接入中，[访问官网](https://ahg.codes) 查看最新列表

---

## 🚀 快速开始

只需3步，3分钟完成接入：

### 第一步：注册获取API Key

前往 👉 [https://ahg.codes](https://ahg.codes) 注册账号，获取专属 API Key。

### 第二步：修改 Base URL

将你的 OpenAI API 调用中的 `base_url` 替换为：

```
https://ahg.codes/v1
```

### 第三步：开始调用

### curl 示例

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "Hello, BlueEagle!"}
    ]
  }'
```

### Python 示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Hello, BlueEagle!"}
    ]
)

print(response.choices[0].message.content)
```

### Node.js 示例

```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',
  baseURL: 'https://ahg.codes/v1'
});

const response = await client.chat.completions.create({
  model: 'gpt-4o',
  messages: [
    { role: 'system', content: 'You are a helpful assistant.' },
    { role: 'user', content: 'Hello, BlueEagle!' }
  ]
});

console.log(response.choices[0].message.content);
```

### 更多模型调用示例

```python
# Claude 3.5 Sonnet
response = client.chat.completions.create(
    model="claude-3-5-sonnet-20241022",
    messages=[{"role": "user", "content": "你好，蓝鹰！"}]
)

# Gemini 2.5 Pro
response = client.chat.completions.create(
    model="gemini-2.5-pro",
    messages=[{"role": "user", "content": "Hello from Gemini!"}]
)
```

---

## 💰 充值与计费说明

### 充值比例：1:1

| 充值金额 | 获得额度 | 等效官方花费 |
|---------|---------|------------|
| ¥10 | $10 | ¥72 |
| ¥50 | $50 | ¥360 |
| ¥100 | $100 | ¥720 |
| ¥500 | $500 | ¥3,600 |

### 实际消耗示例

以 **GPT-4o** 为例（官方价格约 $2.5 / 百万输入Token，$10 / 百万输出Token）：

| 使用量 | 蓝鹰AI网关费用 | 官方费用 | 节省 |
|-------|--------------|---------|------|
| 100万输入Token | **$0.225** | $2.5 | **91%** |
| 100万输出Token | **$0.90** | $10 | **91%** |
| 每天使用500万Token | **~$2.8/天** | ~$31/天 | **91%** |

> 📌 **额度永久有效，不清零。按量计费，用多少扣多少。**

---

## ⚔️ 竞品对比

### 与官方API对比

| 对比维度 | 蓝鹰AI网关 | OpenAI官方 |
|---------|-----------|-----------|
| 价格 | 9% | 100% |
| 支付方式 | 支持人民币 | 仅支持美元/信用卡 |
| 账号门槛 | 手机号注册即可 | 需海外手机号+信用卡 |
| 负载均衡 | 多Key自动切换 | 单Key |
| 故障恢复 | 毫秒级自动 | 手动处理 |

### 与其他中转站对比

| 对比维度 | 蓝鹰AI网关 | 普通中转站 |
|---------|-----------|-----------|
| 倍率 | 0.09x | 0.3x~0.8x |
| 号池 | 100%原生官方 | 混合/掺假/共享 |
| 充值比例 | 1:1 | 1:0.1~0.5 |
| 额度有效期 | 永久 | 30天~1年 |
| 故障切换 | 毫秒级 | 秒级/手动 |
| API兼容性 | 100% OpenAI | 部分兼容 |

---

## 🏗️ 技术架构

```
客户端请求
    │
    ▼
┌─────────────────────────┐
│   蓝鹰AI网关 (Gateway)   │
│                         │
│  ┌───────────────────┐ │
│  │  负载均衡引擎       │ │
│  │  (智能路由分发)     │ │
│  └────────┬──────────┘ │
│           │             │
│  ┌────────▼──────────┐ │
│  │  故障检测 & 自动切换 │ │
│  │  (毫秒级响应)       │ │
│  └────────┬──────────┘ │
│           │             │
│  ┌────────▼──────────┐ │
│  │  100%原生官方号池   │ │
│  │  (独立Key直连)     │ │
│  └────────┬──────────┘ │
└───────────┼─────────────┘
            │
    ┌───────▼───────┐
    │  OpenAI API    │
    │  Claude API    │
    │  Gemini API    │
    └───────────────┘
```

---

## 📞 联系与支持

- 🌐 **官方网站**：[https://ahg.codes](https://ahg.codes)
- 💬 **技术支持**：注册后联系在线客服
- 📧 **邮箱**：通过官网联系表单

---

## ⚠️ 免责声明

本项目为 **蓝鹰AI网关** 的官方宣传介绍仓库。所有API服务由 [ahg.codes](https://ahg.codes) 提供。

- 本仓库仅用于展示和推广蓝鹰AI网关服务
- API服务的具体条款和条件以官网公告为准
- 使用本服务时，请遵守当地法律法规及AI使用规范
- 本仓库中提到的模型名称和商标归其各自所有者所有

---

<div align="center">

**⭐ 如果蓝鹰AI网关对你有帮助，欢迎 Star 本仓库！**

**[👉 立即注册，免费体验](https://ahg.codes)**

Made with ❤️ by BlueEagle AI Team

</div>

---

<details>
<summary>📖 English Version</summary>

<div align="center">

<h1>🦅 BlueEagle AI Gateway</h1>

**The Unified API Gateway for World's Top AI Models — Access All Major AI Models in One Place at Unbeatable Prices**

<p>
  <img src="https://img.shields.io/badge/Rate-0.09x-brightgreen?style=for-the-badge" alt="0.09x Rate" />
  <img src="https://img.shields.io/badge/Exchange-1%3A1-blue?style=for-the-badge" alt="1:1 Rate" />
  <img src="https://img.shields.io/badge/Pool-100%25_Official-orange?style=for-the-badge" alt="Official Pool" />
  <img src="https://img.shields.io/badge/Compatible-OpenAI%20API-purple?style=for-the-badge" alt="OpenAI Compatible" />
  <img src="https://img.shields.io/badge/Free_Trial-Sign_Up-yellow?style=for-the-badge" alt="Free Trial" />
</p>

</div>

---

## 🔥 Why BlueEagle?

### The Numbers Speak

| Metric | BlueEagle | Official Direct | Other Proxies |
|--------|-----------|----------------|---------------|
| **Price Multiplier** | **0.09x (Only 9%)** | 1.0x | 0.3x~0.8x |
| **Exchange Rate** | **1 CNY = 1 USD** | 1 USD = 7.2 CNY | 1 CNY = 0.1~0.5 USD |
| **Pool Quality** | **100% Official** | Native | Mixed/Shared |
| **Failover** | **Millisecond Auto** | None | Seconds/Manual |
| **Billing** | Pay-as-you-go | Pay-as-you-go | Varies |
| **Credit Validity** | **Never Expires** | No limit | 30 days~1 year |

---

## ✨ Core Advantages

- **💰 0.09x Rate** — Only 9% of official pricing, the lowest in the industry
- **🔒 100% Official Pool** — Pure native API keys, zero mixing, zero sharing
- **⚡ Smart Load Balancing** — Multi-key routing with millisecond-level auto failover
- **🔧 Zero Migration** — 100% OpenAI API compatible, just change the base_url
- **🎁 Free Trial** — Sign up and get free credits instantly

---

## 📋 Supported Models

| Provider | Models | Status |
|----------|--------|--------|
| **OpenAI** | GPT-4o, GPT-4o-mini, GPT-4-Turbo, GPT-3.5-Turbo, o1, o3-mini | ✅ Available |
| **Anthropic** | Claude 4 Sonnet, Claude 3.5 Sonnet, Claude 3 Opus, Claude 3 Haiku | ✅ Available |
| **Google** | Gemini 2.5 Pro, Gemini 2.0 Flash, Gemini 1.5 Pro | ✅ Available |
| **Antigravity** | Full Series | ✅ Available |
| **DeepSeek** | DeepSeek-V3, DeepSeek-R1 | 🔜 Coming Soon |
| **Qwen** | Qwen-Max, Qwen-Plus | 🔜 Coming Soon |

---

## 🚀 Quick Start

### 1. Get Your API Key
Visit 👉 [https://ahg.codes](https://ahg.codes) to register and get your API key.

### 2. Set Your Base URL
```
https://ahg.codes/v1
```

### 3. Start Coding

**Python:**
```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "user", "content": "Hello, BlueEagle!"}
    ]
)
print(response.choices[0].message.content)
```

**curl:**
```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{"model":"gpt-4o","messages":[{"role":"user","content":"Hello!"}]}'
```

**Node.js:**
```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',
  baseURL: 'https://ahg.codes/v1'
});

const response = await client.chat.completions.create({
  model: 'gpt-4o',
  messages: [{ role: 'user', content: 'Hello!' }]
});
console.log(response.choices[0].message.content);
```

---

## 💰 Pricing

### Exchange Rate: 1 CNY = 1 USD

| Deposit | Credits | Equivalent Official Cost |
|---------|---------|------------------------|
| ¥10 CNY | $10 | ¥72 CNY |
| ¥100 CNY | $100 | ¥720 CNY |

**Credits never expire. Pay only for what you use.**

---

## 📞 Support

- 🌐 **Website**: [https://ahg.codes](https://ahg.codes)

---

## ⚠️ Disclaimer

This repository serves as the official promotional page for BlueEagle AI Gateway. All API services are provided by [ahg.codes](https://ahg.codes). Please comply with local regulations when using AI services.

---

<div align="center">

**⭐ Star this repo if you find BlueEagle helpful!**

**[👉 Sign Up Now for Free Trial](https://ahg.codes)**

</div>

</details>
