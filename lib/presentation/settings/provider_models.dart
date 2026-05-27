// Static model lists per provider.
// [Free] = confirmed free endpoint from NVIDIA NIM catalog.

const List<Map<String, String>> kNvidiaModels = [
  // abacusai
  {
    'id': 'abacusai/dracarys-llama-3.1-70b-instruct',
    'name': '[Free] Dracarys Llama 3.1 70B',
  },
  // bytedance
  {'id': 'bytedance/seed-oss-36b-instruct', 'name': '[Free] Seed OSS 36B'},
  // deepseek
  {'id': 'deepseek-ai/deepseek-v4-flash', 'name': 'DeepSeek V4 Flash'},
  {'id': 'deepseek-ai/deepseek-v4-pro', 'name': 'DeepSeek V4 Pro'},
  // google
  {'id': 'google/codegemma-7b', 'name': 'CodeGemma 7B'},
  {'id': 'google/gemma-2-2b-it', 'name': '[Free] Gemma 2 2B IT'},
  {'id': 'google/gemma-3n-e2b-it', 'name': '[Free] Gemma 3N E2B IT'},
  {'id': 'google/gemma-3n-e4b-it', 'name': '[Free] Gemma 3N E4B IT'},
  {'id': 'google/gemma-7b', 'name': 'Gemma 7B'},
  {'id': 'google/paligemma', 'name': '[Free] PaLI Gemma (Non-Commercial)'},
  // meta
  {'id': 'meta/llama2-70b', 'name': 'Llama 2 70B'},
  {'id': 'meta/llama-3.1-8b-instruct', 'name': 'Llama 3.1 8B Instruct'},
  {'id': 'meta/llama-3.1-70b-instruct', 'name': 'Llama 3.1 70B Instruct'},
  {'id': 'meta/llama-3.2-1b-instruct', 'name': 'Llama 3.2 1B Instruct'},
  {'id': 'meta/llama-3.2-3b-instruct', 'name': 'Llama 3.2 3B Instruct'},
  {'id': 'meta/llama-3.3-70b-instruct', 'name': 'Llama 3.3 70B Instruct'},
  {
    'id': 'meta/llama-4-maverick-17b-128e-instruct',
    'name': '[Free] Llama 4 Maverick 17B 128E',
  },
  {'id': 'meta/llama-guard-4-12b', 'name': '[Free] Llama Guard 4 12B'},
  // microsoft
  {'id': 'microsoft/phi-4-mini-instruct', 'name': 'Phi-4 Mini Instruct'},
  {
    'id': 'microsoft/phi-4-mini-flash-reasoning',
    'name': 'Phi-4 Mini Flash Reasoning',
  },
  {
    'id': 'microsoft/phi-4-multimodal-instruct',
    'name': '[Free] Phi-4 Multimodal',
  },
  // minimaxai
  {'id': 'minimaxai/minimax-m2.5', 'name': 'MiniMax M2.5'},
  {'id': 'minimaxai/minimax-m2.7', 'name': '[Free] MiniMax M2.7'},
  // mistralai
  {
    'id': 'mistralai/magistral-small-2506',
    'name': '[Free] Magistral Small 2506',
  },
  {'id': 'mistralai/mistral-7b-instruct-v0.3', 'name': 'Mistral 7B v0.3'},
  {
    'id': 'mistralai/mistral-large-3-675b-instruct-2512',
    'name': '[Free] Mistral Large 3 675B',
  },
  {
    'id': 'mistralai/mistral-medium-3-instruct',
    'name': '[Free] Mistral Medium 3',
  },
  {'id': 'mistralai/mistral-nemotron', 'name': '[Free] Mistral Nemotron'},
  {'id': 'mistralai/mixtral-8x22b-instruct', 'name': 'Mixtral 8x22B'},
  {'id': 'mistralai/mixtral-8x7b-instruct', 'name': 'Mixtral 8x7B'},
  // moonshotai
  {'id': 'moonshotai/kimi-k2-instruct', 'name': 'Kimi K2 Instruct'},
  {'id': 'moonshotai/kimi-k2-thinking', 'name': 'Kimi K2 Thinking'},
  // nvidia
  {
    'id': 'nvidia/llama-3.1-nemoguard-8b-content-safety',
    'name': '[Free] NemoGuard 8B Safety',
  },
  {
    'id': 'nvidia/llama-3.1-nemoguard-8b-topic-control',
    'name': '[Free] NemoGuard 8B Topic',
  },
  {
    'id': 'nvidia/llama-3.1-nemotron-nano-8b-v1',
    'name': '[Free] Nemotron Nano 8B v1',
  },
  {
    'id': 'nvidia/llama-3.1-nemotron-safety-guard-8b-v3',
    'name': '[Free] Nemotron Safety Guard 8B',
  },
  {
    'id': 'nvidia/llama-3.1-nemotron-ultra-253b-v1',
    'name': '[Free] Nemotron Ultra 253B',
  },
  {
    'id': 'nvidia/llama-3.3-nemotron-super-49b-v1',
    'name': '[Free] Nemotron Super 49B v1',
  },
  {
    'id': 'nvidia/llama-3.3-nemotron-super-49b-v1.5',
    'name': '[Free] Nemotron Super 49B v1.5',
  },
  {
    'id': 'nvidia/nemotron-3-content-safety',
    'name': '[Free] Nemotron Content Safety',
  },
  {'id': 'nvidia/nemotron-3-nano-30b-a3b', 'name': 'Nemotron 3 Nano 30B'},
  {'id': 'nvidia/nemotron-3-super-120b-a12b', 'name': 'Nemotron 3 Super 120B'},
  {
    'id': 'nvidia/nemotron-content-safety-reasoning-4b',
    'name': '[Free] Nemotron Safety Reasoning 4B',
  },
  {'id': 'nvidia/nemotron-mini-4b-instruct', 'name': '[Free] Nemotron Mini 4B'},
  {'id': 'nvidia/nemotron-voicechat', 'name': '[Free] Nemotron Voicechat'},
  {'id': 'nvidia/nvidia-nemotron-nano-9b-v2', 'name': 'Nemotron Nano 9B v2'},
  {
    'id': 'nvidia/riva-translate-4b-instruct-v1_1',
    'name': '[Free] Riva Translate 4B',
  },
  {'id': 'nvidia/usdcode', 'name': '[Free] USD Code Generator'},
  // openai
  {'id': 'openai/gpt-oss-20b', 'name': 'GPT OSS 20B'},
  {'id': 'openai/gpt-oss-120b', 'name': 'GPT OSS 120B'},
  // qwen
  {'id': 'qwen/qwen2.5-coder-7b-instruct', 'name': 'Qwen 2.5 Coder 7B'},
  {'id': 'qwen/qwen2.5-coder-32b-instruct', 'name': 'Qwen 2.5 Coder 32B'},
  {'id': 'qwen/qwen3-5-122b-a10b', 'name': 'Qwen3 122B'},
  {
    'id': 'qwen/qwen3-coder-480b-a35b-instruct',
    'name': '[Free] Qwen3 Coder 480B',
  },
  {'id': 'qwen/qwen3-next-80b-a3b-instruct', 'name': 'Qwen3 Next 80B Instruct'},
  {'id': 'qwen/qwen3-next-80b-a3b-thinking', 'name': 'Qwen3 Next 80B Thinking'},
  {'id': 'qwen/qwq-32b', 'name': 'QwQ 32B'},
  // others
  {'id': 'sarvamai/sarvam-m', 'name': 'Sarvam M'},
  {'id': 'stepfun-ai/step-3-5-flash', 'name': '[Free] Step 3.5 Flash'},
  {'id': 'stockmark/stockmark-2-100b-instruct', 'name': 'Stockmark 2 100B'},
  {
    'id': 'upstage/solar-10.7b-instruct',
    'name': '[Free] Solar 10.7B (Non-Commercial)',
  },
  {'id': 'z-ai/glm4.7', 'name': 'GLM 4.7'},
  {'id': 'z-ai/glm5.1', 'name': 'GLM 5.1'},
];

const List<Map<String, String>> kOpenAIModels = [
  {'id': 'gpt-5.5', 'name': 'GPT-5.5 (Frontier)'},
  {'id': 'gpt-5.4', 'name': 'GPT-5.4'},
  {'id': 'gpt-5.4-mini', 'name': 'GPT-5.4 Mini'},
  {'id': 'gpt-5.3-codex', 'name': 'GPT-5.3 Codex'},
  {'id': 'gpt-5.2', 'name': 'GPT-5.2'},
];

const List<Map<String, String>> kGeminiModels = [
  {'id': 'gemini-2.5-pro-preview-06-05', 'name': 'Gemini 2.5 Pro'},
  {'id': 'gemini-2.5-flash-preview-05-20', 'name': 'Gemini 2.5 Flash'},
  {'id': 'gemini-2.0-flash', 'name': 'Gemini 2.0 Flash'},
  {'id': 'gemini-2.0-flash-lite', 'name': 'Gemini 2.0 Flash Lite'},
  {'id': 'gemini-1.5-pro', 'name': 'Gemini 1.5 Pro'},
  {'id': 'gemini-1.5-flash', 'name': 'Gemini 1.5 Flash'},
  {'id': 'gemini-1.5-flash-8b', 'name': 'Gemini 1.5 Flash 8B'},
];
