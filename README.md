# Logseq Watchdog Automation

This repository contains the scripts and service files to:
- Monitor Logseq journal changes
- Summarize the content
- Push updates to GitHub
- Send mobile alerts via Pushover
- Auto-start on system boot using systemd

## Setup Instructions

1. Copy `logseq_journal_watchdog.sh` to `~/OneDrive/System/`, make it executable.
2. Move the service file to `/etc/systemd/system/`, then run `sudo systemctl daemon-reload` and `sudo systemctl enable --now logseq-watchdog.service`.
3. Customize the Pushover tokens section as needed.
4. Ensure the `/mnt/ssd/Memory` repo is initialized and set correctly for Git.
