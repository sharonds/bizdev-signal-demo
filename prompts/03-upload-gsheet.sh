#!/bin/bash
# Upload extracted likers to Google Sheets
# Requires: gws CLI (https://github.com/nicholasgasior/gws) authenticated

set -e

DATA_DIR="$(dirname "$0")/../data"
CSV_FILE="$DATA_DIR/likers.csv"

if [ ! -f "$CSV_FILE" ]; then
  echo "Error: $CSV_FILE not found. Run 02-extract-likers.sh first."
  exit 1
fi

COUNT=$(tail -n +2 "$CSV_FILE" | wc -l | tr -d ' ')
SHEET_NAME="LinkedIn Signals — $(date '+%b %d %H:%M')"

echo "Creating Google Sheet: $SHEET_NAME"

SHEET_ID=$(gws sheets spreadsheets create --json "{\"properties\": {\"title\": \"$SHEET_NAME\"}}" 2>&1 | grep spreadsheetId | head -1 | sed 's/.*: "//;s/".*//')

if [ -z "$SHEET_ID" ]; then
  echo "Error: Could not create Google Sheet. Is gws authenticated?"
  exit 1
fi

JSON_VALUES=$(python3 -c "
import csv, json, sys
rows = []
with open(sys.argv[1]) as f:
    for row in csv.reader(f):
        rows.append(row)
print(json.dumps(rows))
" "$CSV_FILE")

gws sheets +append --spreadsheet "$SHEET_ID" --json-values "$JSON_VALUES" > /dev/null 2>&1

echo ""
echo "Uploaded $COUNT prospects"
echo "OPEN: https://docs.google.com/spreadsheets/d/$SHEET_ID"
