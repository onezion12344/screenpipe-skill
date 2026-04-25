# screenpipe-skill

WorkBuddy skill for [screenpipe](https://github.com/screenpipe/screenpipe) - 24/7 本地屏幕 + 麦克风录制，支持 AI 查询。

## 功能

- 持续录制屏幕和音频，本地存储
- OCR 文字识别（支持 50+ 语言）
- 音频转录（Whisper / Deepgram）
- 本地 AI 查询（Ollama / OpenRouter / OpenAI / Claude）
- SQLite 数据库，支持结构化搜索
- Pipe 插件系统

## 安装

```bash
# macOS
brew install screenpipe

# Linux
curl -fsSL https://raw.githubusercontent.com/screenpipe/screenpipe/main/install.sh | bash
```

## 配置文件

| 文件 | 用途 | 推荐场景 |
|------|------|----------|
| `screenpipe-low-ram.toml` | 低内存版 | 日常使用，不需要 OCR |
| `screenpipe-openrouter.toml` | OpenRouter 版 | 使用免费 AI 模型做 OCR |

## 快速开始

```bash
# 启动录制 + API 服务器（默认端口 3030）
screenpipe

# 使用低内存配置
screenpipe --config ~/.screenpipe/screenpipe-low-ram.toml

# 使用 OpenRouter 免费模型
screenpipe --config ~/.screenpipe/screenpipe-openrouter.toml
```

## OpenRouter 免费模型推荐

| 模型 | 特点 | 适用场景 |
|------|------|----------|
| `google/gemini-2.0-flash-thinking` | 免费，推理快 | 日常 OCR、分析 |
| `anthropic/claude-3.5-haiku` | 免费，Claude 轻量版 | 文本理解 |
| `deepseek/deepseek-r1` | 免费，推理能力强 | 复杂分析任务 |
| `qwen/qwen-2.5-72b-instruct` | 免费，中文强 | 中文 OCR |

### 配置 OpenRouter

1. 获取 API Key：https://openrouter.ai/keys
2. 编辑 `screenpipe-openrouter.toml`，填入你的 API Key
3. 选择合适的模型

## 优化配置对比

| 设置 | 低内存版 | OpenRouter 版 |
|------|----------|---------------|
| 帧率 | 5 fps | 5 fps |
| OCR | ❌ 关 | ✅ 开 |
| 音频 | ❌ 关 | ❌ 关 |
| 视频质量 | 50 | 50 |
| 数据保留 | 7 天 | 7 天 |
| AI 模型 | 无 | OpenRouter 免费模型 |

## 自动化

### 看门狗脚本（内存监控）

```bash
# 后台运行，自动监控内存
nohup bash screenpipe-watchdog.sh &

# 日志查看
tail -f ~/.screenpipe/watchdog.log
```

内存超过 5GB 自动重启。

### 开机自启（macOS LaunchD）

```bash
# 安装服务
cp com.onezion.screenpipe.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/com.onezion.screenpipe.plist
```

## 资源消耗

| 资源 | 低内存版 | OpenRouter 版 |
|------|----------|---------------|
| CPU | ~2-5% | ~5-10% |
| 内存 | 0.5-1 GB | 1-3 GB |
| 磁盘 | ~3-5 GB/月 | ~5-10 GB/月 |

## 常见问题

### Q: 内存占用太高？
使用低内存配置文件，或启用看门狗脚本自动监控。

### Q: API 连接失败？
确认 screenpipe 在运行：`pgrep screenpipe`
检查端口：`lsof -i :3030`

### Q: 录制权限被拒绝？
macOS: 系统设置 → 隐私与安全性 → 屏幕录制 → 启用 screenpipe

## 官方资源

- 官网：https://screenpi.pe
- 文档：https://docs.screenpi.pe
- GitHub：https://github.com/screenpipe/screenpipe
- OpenRouter：https://openrouter.ai
