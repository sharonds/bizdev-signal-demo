#!/bin/bash
# Extract likers from an open LinkedIn reactions modal
#
# Prerequisites:
#   1. Run 01-connect-linkedin.sh first
#   2. Find a reactions button: agent-browser snapshot -i | grep reaction
#   3. Click it: agent-browser click @eXXX
#   4. Wait 2 seconds for the modal to load
#   5. Run this script

set -e

OUTPUT_DIR="$(dirname "$0")/../data"
mkdir -p "$OUTPUT_DIR"

echo "Scrolling modal to load all likers..."
agent-browser eval '(() => {
  const modal = document.querySelector("[role=\"dialog\"]");
  if (!modal) return "NO_MODAL";
  const content = modal.querySelector(".artdeco-modal__content") || modal;
  content.scrollTop += 800;
  return "SCROLLED";
})()' > /dev/null 2>&1

sleep 2

echo "Extracting likers..."
agent-browser eval '(() => {
  const modal = document.querySelector("[role=\"dialog\"]");
  if (!modal) return JSON.stringify([]);
  const listItems = modal.querySelectorAll("li");
  const results = [];
  const seen = new Set();
  for (const li of listItems) {
    const link = li.querySelector("a[href*=\"/in/\"]");
    if (!link) continue;
    const match = link.href.match(/\/in\/([^/?#]+)/);
    if (!match || seen.has(match[1])) continue;
    seen.add(match[1]);
    const spans = li.querySelectorAll("span[aria-hidden=\"true\"]");
    let name = "", title = "";
    if (spans.length >= 1) name = spans[0].textContent.trim();
    if (spans.length >= 2) title = spans[1].textContent.trim();
    if (!name) name = link.textContent.trim().split("\n")[0].trim().replace(/View.*profile$/, "").trim();
    results.push({
      name: name,
      title: title.replace(/^[·\s]+/, "").trim(),
      profile: "https://www.linkedin.com/in/" + match[1] + "/"
    });
  }
  return JSON.stringify(results);
})()' > "$OUTPUT_DIR/likers-raw.txt"

python3 -c "
import json, csv, sys

raw = open(sys.argv[1]).read().strip()
if raw.startswith('\"') and raw.endswith('\"'):
    raw = json.loads(raw)
data = json.loads(raw) if isinstance(raw, str) else raw

with open(sys.argv[2], 'w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['Name', 'Title', 'Profile URL'])
    for item in data:
        name = item.get('name', '')
        if name:
            writer.writerow([name, item.get('title', ''), item.get('profile', '')])

print(f'Extracted {len(data)} likers')
" "$OUTPUT_DIR/likers-raw.txt" "$OUTPUT_DIR/likers.csv"

# Clean up raw file
rm -f "$OUTPUT_DIR/likers-raw.txt"

echo ""
echo "--- RESULTS ---"
column -t -s, "$OUTPUT_DIR/likers.csv" | head -20
echo ""
echo "Next: run 03-upload-gsheet.sh to upload to Google Sheets"
