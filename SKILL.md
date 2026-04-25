# Screenpipe CLI

> 24/7 屏幕 + 麦克风录制，本地存储，AI 查询

## 快速开始

```bash
# 检查版本
screenpipe --version

# 查看帮助
screenpipe --help

# 启动录制 + API 服务器（默认端口 3030）
screenpipe

# 关闭录制
killall screenpipe
```

## 常用命令

```bash
# 只录屏，关闭音频（节省资源）
screenpipe --disable-audio

# 降低帧率省空间（1 FPS ≈ 30 GB/月）
screenpipe --fps 1

# 指定中文 OCR
screenpipe --language chinese

# 使用本地 Whisper 转录（省 API 费用）
screenpipe -a whisper-large-v3-turbo

# 用 Ollama 本地 AI（完全免费）
screenpipe --enable-llm

# 列出可用显示器
screenpipe --list-monitors

# 指定录某个显示器
screenpipe -m 1

# 忽略特定窗口（如 Spotify）
screenpipe --ignored-windows "Spotify"

# 只录特定窗口
screenpipe --included-windows "Chrome"

# 关闭遥测
screenpipe --disable-telemetry

# 开启调试日志
screenpipe --debug

# 自定义数据目录
screenpipe --data-dir /path/to/data

# 自定义端口
screenpipe -p 8080
```

## Pipe 插件管理

```bash
# 查看可用 Pipe
screenpipe pipe list

# 安装 Pipe
screenpipe pipe install <pipe-name>

# 运行 Pipe
screenpipe pipe run <pipe-name>

# 查看 Pipe 帮助
screenpipe pipe --help
```

## API 查询

启动后访问 http://localhost:3030

### 搜索屏幕文本

```bash
curl "http://localhost:3030/api/search?q=hello&limit=10"
```

### 获取帧数据

```bash
curl "http://localhost:3030/api/frames?start=2026-04-25T00:00:00Z&end=2026-04-26T00:00:00Z"
```

### 获取音频转录

```bash
curl "http://localhost:3030/api/audio_transcriptions?limit=50"
```

### 获取 UI 事件

```bash
curl "http://localhost:3030/api/ui_events?limit=50"
```

## 数据存储位置

```
~/.screenpipe/
├── data/              # 视频/音频/截图文件
├── db.sqlite         # SQLite 数据库
├── db.sqlite-wal     # WAL 日志
└── screenpipe.log    # 日志文件
```

## 数据库表

| 表名 | 内容 |
|------|------|
| `frames` | 每帧元数据（时间戳/App/URL） |
| `ocr_text` | OCR 提取的文字 |
| `audio_chunks` | 音频文件路径 |
| `audio_transcriptions` | 音频转录文本 |
| `ui_events` | 点击/按键/剪贴板事件 |
| `memories` | AI 提取的持久化知识 |

## 资源消耗（官方参考）

| 资源 | 消耗 |
|------|------|
| CPU | ~5-10% |
| 内存 | 0.5-3 GB |
| 磁盘 | ~5-10 GB/月（1 FPS） |

## OCR 语言支持

中文、德语、西班牙语、英语、俄语、韩语、法语、日语、葡萄牙语等 50+ 种语言。

## AI 集成

| 方式 | 配置 |
|------|------|
| **OpenAI** | API Key |
| **Claude** | API Key |
| **Ollama（本地）** | `screenpipe --enable-llm`，需先跑 `ollama serve` |
| **Deepgram** | API Key（音频转录） |

## 常见问题

### Q: 录制权限被拒绝？
macOS 需要在「系统设置 → 隐私与安全性 → 屏幕录制」中授权。

### Q: 内存占用太高？
降低帧率 `screenpipe --fps 0.5`，或使用低内存配置文件。

### Q: 怎么卸载？
```bash
# macOS
brew uninstall screenpipe
rm -rf ~/.screenpipe

# 删除所有数据
rm -rf ~/.screenpipe
```

### Q: API 连接失败？
确认 screenpipe 在运行且端口没被占用：`lsof -i :3030`

## 官方资源

- 官网：https://screenpi.pe
- 文档：https://docs.screenpi.pe
- GitHub：https://github.com/screenpipe/screenpipe
- Pipe 商店：https://docs.screenpi.pe/pipe-store
