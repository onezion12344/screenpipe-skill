# screenpipe-skill

WorkBuddy skill for [screenpipe](https://github.com/screenpipe/screenpipe) - 24/7 本地屏幕 + 麦克风录制，支持 AI 查询。

## 功能

- 持续录制屏幕和音频，本地存储
- OCR 文字识别（支持 50+ 语言）
- 音频转录（Whisper / Deepgram）
- 本地 AI 查询（Ollama / OpenAI / Claude）
- SQLite 数据库，支持结构化搜索
- Pipe 插件系统

## 安装

### 1. 安装 screenpipe

```bash
# macOS
brew install screenpipe

# Linux
curl -fsSL https://raw.githubusercontent.com/screenpipe/screenpipe/main/install.sh | bash
```

### 2. 授予屏幕录制权限

macOS: 系统设置 → 隐私与安全性 → 屏幕录制 → 启用 screenpipe

### 3. 下载本 Skill

将 `screenpipe.toml` 和 `SKILL.md` 复制到 `~/.screenpipe/`

## 快速开始

```bash
# 启动录制 + API 服务器（默认端口 3030）
screenpipe

# 查看帮助
screenpipe --help
```

## 优化配置

使用 `screenpipe-low-ram.toml` 可以大幅降低资源占用：

| 设置 | 默认 | 低内存版 |
|------|------|----------|
| 帧率 | 30 fps | 5 fps |
| OCR | 开 | 关 |
| 音频 | 开 | 关 |
| 视频质量 | 高 | 50 |
| 数据保留 | 永久 | 7 天 |

```bash
# 使用低内存配置
screenpipe --config ~/.screenpipe/screenpipe-low-ram.toml
```

## 资源消耗

| 资源 | 消耗 |
|------|------|
| CPU | ~5-10% |
| 内存 | 0.5-3 GB（低配版更低） |
| 磁盘 | ~5-10 GB/月（1 FPS） |

## 常见问题

### Q: 内存占用太高？
降低帧率 `screenpipe --fps 0.5`，或使用低内存配置文件。

### Q: 录制权限被拒绝？
macOS 需要在「系统设置 → 隐私与安全性 → 屏幕录制」中授权。

### Q: API 连接失败？
确认 screenpipe 在运行且端口没被占用：`lsof -i :3030`

## 官方资源

- 官网：https://screenpi.pe
- 文档：https://docs.screenpi.pe
- GitHub：https://github.com/screenpipe/screenpipe
- Pipe 商店：https://docs.screenpi.pe/pipe-store
