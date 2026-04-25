#!/bin/bash
# screenpipe-watchdog.sh
# 监控 screenpipe 内存使用，超限时自动重启

MAX_MEMORY_MB=5000  # 5GB 内存上限
CHECK_INTERVAL=60   # 每 60 秒检查一次
LOG_FILE="$HOME/.screenpipe/watchdog.log"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

while true; do
    if pgrep -x screenpipe > /dev/null 2>&1; then
        # 获取 screenpipe 内存使用（单位 KB）
        MEM_KB=$(ps aux | grep -x screenpipe | grep -v grep | awk '{print $6}')
        
        if [ -n "$MEM_KB" ]; then
            MEM_MB=$((MEM_KB / 1024))
            
            if [ "$MEM_MB" -gt "$MAX_MEMORY_MB" ]; then
                log "⚠️ 内存使用 ${MEM_MB}MB 超过上限 ${MAX_MEMORY_MB}MB，重启 screenpipe..."
                pkill -9 screenpipe
                sleep 5
                screenpipe --config "$HOME/.screenpipe/screenpipe-low-ram.toml" &
                log "✅ screenpipe 已重启"
            else
                log "✓ screenpipe 内存使用 ${MEM_MB}MB，正常"
            fi
        fi
    else
        log "🚀 screenpipe 未运行，启动中..."
        screenpipe --config "$HOME/.screenpipe/screenpipe-low-ram.toml" &
        log "✅ screenpipe 已启动"
    fi
    
    sleep "$CHECK_INTERVAL"
done
