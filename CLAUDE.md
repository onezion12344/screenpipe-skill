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

## Important Notes

- All data is **local only** - no cloud upload
- Recordings are stored in `~/.screenpipe/data/`
- Old data auto-deletes based on config (default: 7 days with low-ram config)
- Memory usage should stay under 5GB with optimized config

## Troubleshooting

| Issue | Solution |
|-------|----------|
| API not responding | Check if screenpipe is running: `pgrep screenpipe` |
| Permission denied | Grant screen recording in System Settings |
| High memory | Use low-ram config: `screenpipe --config ~/.screenpipe/screenpipe-low-ram.toml` |
| No data | Check data directory exists: `ls ~/.screenpipe/data/` |
