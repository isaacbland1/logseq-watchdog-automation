#!/bin/bash

# 🧠 Logseq Memory Watchdog
JOURNAL_DIR="/mnt/ssd/Memory/journals"
SUMMARY_PAGE="/mnt/ssd/Memory/pages/Summary_$(date +%Y-%m-%d).md"
GPT_CONTEXT_OUT="/mnt/ssd/Memory/logseq/context.txt"

# 🔔 Pushover credentials
PUSHOVER_USER_KEY="u9bs2w8mapu61dvd9fjops7ugv1ok7"
PUSHOVER_API_TOKEN="azXJ5pX3Gpv6R6ymvL1K7G7YfEDs1P"  # Known good app token

# 🔔 Send Pushover push
send_pushover() {
  curl -s \
    -F "token=$PUSHOVER_API_TOKEN" \
    -F "user=$PUSHOVER_USER_KEY" \
    -F "title=🧠 Logseq Memory Update" \
    -F "message=$1" \
    https://api.pushover.net/1/messages.json > /dev/null
}

# 👁️ Watch for changes in the journals folder
inotifywait -m -e modify,create "$JOURNAL_DIR" --format '%w%f' | while read file; do
  echo "[WATCHDOG] Change detected in: $file"

  # 📄 Extract journal content
  CONTENT=$(cat "$file")
  SUMMARY=$(echo "$CONTENT" | head -n 20)

  # 📝 Write to daily summary page
  echo -e "\n## $(basename "$file")\n\n$SUMMARY" >> "$SUMMARY_PAGE"

  # 🔄 Save context for AI use
  echo "$SUMMARY" > "$GPT_CONTEXT_OUT"

  # 🔔 Send alert
  send_pushover "📝 Journal updated: $(basename "$file")"
done
