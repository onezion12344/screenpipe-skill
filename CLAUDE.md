# screenpipe AI Agent Guide

This document explains how AI agents (like WorkBuddy) should interact with screenpipe.

## Overview

screenpipe records your screen 24/7 and stores everything locally in SQLite. AI agents can query this data to recall what you saw or did.

## Data Location

```
~/.screenpipe/
├── db.sqlite              # Main database
├── data/                  # Video/audio files
│   └── screens/          # Screen recordings
│   └── audio/            # Audio recordings
└── screenpipe.toml       # Configuration
```

## Database Schema

### Key Tables

```sql
-- Screen frames with metadata
SELECT * FROM frames 
WHERE app_name LIKE '%Chrome%' 
ORDER BY created_at DESC LIMIT 10;

-- OCR text extracted from screen
SELECT * FROM ocr_text 
WHERE text LIKE '%meeting%' 
ORDER BY created_at DESC LIMIT 10;

-- Audio transcriptions
SELECT * FROM audio_transcriptions 
WHERE text LIKE '%important%' 
ORDER BY created_at DESC LIMIT 10;

-- UI events (clicks, keystrokes)
SELECT * FROM ui_events 
ORDER BY created_at DESC LIMIT 10;
```

## API Endpoints

screenpipe runs an HTTP server on port 3030:

```bash
# Search all content
curl "http://localhost:3030/api/search?q=your+query&limit=10"

# Get frames from time range
curl "http://localhost:3030/api/frames?start=2026-04-25T00:00:00Z&end=2026-04-26T00:00:00Z"

# Get audio transcriptions
curl "http://localhost:3030/api/audio_transcriptions?limit=50"

# Get specific app content
curl "http://localhost:3030/api/frames?app_name=Chrome&limit=10"
```

## AI Provider Configuration

### OpenRouter (Recommended - Free Models)

screenpipe supports OpenRouter via the "custom" provider:

1. Get API key: https://openrouter.ai/keys
2. Use config file: `screenpipe-openrouter.toml`
3. Or set via UI: Settings → AI & Providers → Custom

```toml
[llm]
provider = "custom"
model = "google/gemini-2.0-flash-thinking"
base_url = "https://openrouter.ai/api/v1"
api_key = "YOUR_OPENROUTER_API_KEY"
```

### Free Models on OpenRouter

| Model | Context | Best For |
|-------|---------|-----------|
| `google/gemini-2.0-flash-thinking` | 32K | Fast OCR, daily summaries |
| `anthropic/claude-3.5-haiku` | 200K | Text understanding |
| `deepseek/deepseek-r1` | 128K | Complex reasoning |
| `qwen/qwen-2.5-72b-instruct` | 32K | Chinese OCR |

### Other Providers

| Provider | Config |
|----------|--------|
| OpenAI | `provider = "openai"`, set `OPENAI_API_KEY` |
| Ollama | `provider = "native-ollama"` (localhost:11434) |
| Screenpipe Cloud | `provider = "pi"` (default, uses Claude) |

## Agent Workflow

1. **Check if screenpipe is running**
   ```bash
   pgrep -x screenpipe || echo "not running"
   ```

2. **Query for context**
   - Use `/api/search` for natural language queries
   - Use direct SQL for structured queries

3. **Memory extraction**
   - Look in `memories` table for AI-extracted key points
   - Query `ocr_text` for specific content you saw earlier

## Memory Management

| Config | Memory Usage | OCR |
|--------|--------------|-----|
| Low-ram | 0.5-1 GB | ❌ |
| OpenRouter | 1-3 GB | ✅ |

Use watchdog script for automatic restarts when memory exceeds limits.

## Troubleshooting

| Issue | Solution |
|-------|----------|
| API not responding | Check if running: `pgrep screenpipe` |
| Permission denied | Grant screen recording in System Settings |
| High memory | Use low-ram config or watchdog script |
| No data | Check data dir: `ls ~/.screenpipe/data/` |
