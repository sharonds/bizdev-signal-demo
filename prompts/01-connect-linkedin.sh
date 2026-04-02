#!/bin/bash
# Connect to LinkedIn with a saved browser session
#
# Setup (first time only):
#   agent-browser --profile ~/.signal-bot open https://www.linkedin.com
#   Log in manually. Close: agent-browser close
#
# After that, every run reuses the saved session.

PROFILE="${SIGNAL_BOT_PROFILE:-$HOME/.signal-bot}"
LINKEDIN_USER="${1:-YOUR_USERNAME}"

if [ "$LINKEDIN_USER" = "YOUR_USERNAME" ]; then
  echo "Usage: ./01-connect-linkedin.sh <your-linkedin-slug>"
  echo "Example: ./01-connect-linkedin.sh jane-smith"
  exit 1
fi

agent-browser close 2>/dev/null
agent-browser dashboard start 2>/dev/null &
sleep 2
agent-browser --profile "$PROFILE" \
  open "https://www.linkedin.com/in/$LINKEDIN_USER/recent-activity/all/"

echo ""
echo "Connected. Dashboard: http://localhost:4848"
echo "Next: agent-browser snapshot -i | grep reaction"
