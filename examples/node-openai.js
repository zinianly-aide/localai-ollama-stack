/**
 * LocalAI + Ollama Stack - Node.js OpenAI SDK 示例
 *
 * 安装依赖：
 *   npm install openai
 *
 * 运行：
 *   node node-openai.js
 */

import OpenAI from 'openai';

// 初始化 OpenAI 客户端（连接到 LocalAI）
const client = new OpenAI({
  baseURL: 'http://localhost:8080/v1',
  apiKey: 'not-needed', // LocalAI 默认不需要认证
});

// 模型选择
const MODELS = {
  CHINESE: 'qwen2.5-7b',      // 中文对话、代码
  ENGLISH: 'llama3.1-8b',     // 英文通用
  REASONING: 'deepseek-r1-7b' // 复杂推理
};

/**
 * 1. 简单对话
 */
async function simpleChat() {
  console.log('\n=== 简单对话 ===\n');

  const response = await client.chat.completions.create({
    model: MODELS.CHINESE,
    messages: [
      { role: 'user', content: '用一句话介绍 LocalAI 和 Ollama 的区别。' }
    ],
    max_tokens: 200,
  });

  console.log(response.choices[0].message.content);
}

/**
 * 2. 代码生成
 */
async function codeGeneration() {
  console.log('\n=== 代码生成 ===\n');

  const response = await client.chat.completions.create({
    model: MODELS.CHINESE,
    messages: [
      {
        role: 'system',
        content: '你是一个专业的程序员，请只输出代码，不要解释。'
      },
      {
        role: 'user',
        content: '写一个 JavaScript 函数实现二分查找'
      }
    ],
    max_tokens: 500,
    temperature: 0.3,
  });

  console.log(response.choices[0].message.content);
}

/**
 * 3. 流式响应
 */
async function streamingChat() {
  console.log('\n=== 流式响应 ===\n');

  const stream = await client.chat.completions.create({
    model: MODELS.ENGLISH,
    messages: [
      { role: 'user', content: 'Tell me a short story about a robot.' }
    ],
    stream: true,
    max_tokens: 300,
  });

  process.stdout.write('AI: ');
  for await (const chunk of stream) {
    const content = chunk.choices[0]?.delta?.content || '';
    process.stdout.write(content);
  }
  console.log('\n');
}

/**
 * 4. 多轮对话
 */
async function multiTurnChat() {
  console.log('\n=== 多轮对话 ===\n');

  const messages = [
    { role: 'user', content: '什么是 RESTful API？' },
    {
      role: 'assistant',
      content: 'RESTful API 是一种使用 HTTP 协议的网络 API 设计风格...'
    },
    { role: 'user', content: '它和 GraphQL 有什么区别？' }
  ];

  const response = await client.chat.completions.create({
    model: MODELS.CHINESE,
    messages: messages,
    max_tokens: 500,
  });

  console.log(response.choices[0].message.content);
}

/**
 * 5. 数学推理 (使用 DeepSeek-R1)
 */
async function mathReasoning() {
  console.log('\n=== 数学推理 ===\n');

  const response = await client.chat.completions.create({
    model: MODELS.REASONING,
    messages: [
      {
        role: 'user',
        content: '小明有 10 个苹果，吃了 3 个，又买了一倍的苹果，现在有几个？请逐步推理。'
      }
    ],
    max_tokens: 1000,
    temperature: 0.6,
  });

  console.log(response.choices[0].message.content);
}

/**
 * 主函数
 */
async function main() {
  try {
    // 检查连接
    console.log('正在连接 LocalAI...');
    const models = await client.models.list();
    console.log('✓ 连接成功！可用模型:', models.data.map(m => m.id).join(', '));

    // 运行示例
    await simpleChat();
    await codeGeneration();
    await streamingChat();
    await multiTurnChat();
    await mathReasoning();

    console.log('\n✓ 所有示例运行完成！\n');
  } catch (error) {
    console.error('错误:', error.message);
    process.exit(1);
  }
}

// 运行
main();
