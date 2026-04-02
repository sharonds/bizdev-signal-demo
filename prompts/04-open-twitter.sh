#!/bin/bash
# Open X/Twitter to show cross-platform browser automation

PROFILE="${SIGNAL_BOT_PROFILE:-$HOME/.signal-bot}"

agent-browser --profile "$PROFILE" open "https://x.com/home"

echo ""
echo "X/Twitter connected. Dashboard: http://localhost:4848"
