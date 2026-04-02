# BizDev Signal Intelligence

AI agents + browser automation for finding warm leads automatically.

Presentation, demo scripts, and examples from a podcast on how business developers can use AI agents to track buying signals across LinkedIn, X, and other platforms.

## What's Inside

```
presentation.html     Slide deck (open in any browser)
prompts/              Demo scripts for live signal extraction
data/                 Example output data
screenshots/          Screenshots from the demo
```

## Quick Start

### 1. Install Agent Browser

```bash
npm install -g agent-browser
agent-browser dashboard install
```

### 2. Log into LinkedIn once

```bash
agent-browser --profile ~/.signal-bot open https://www.linkedin.com
# Log in manually. Your session is saved to ~/.signal-bot/
# Close the browser: agent-browser close
```

### 3. Extract likers from any post

```bash
# Open someone's activity page
./prompts/01-connect-linkedin.sh your-linkedin-slug

# Find the reactions button
agent-browser snapshot -i | grep reaction

# Click it (replace @eXXX with the actual ref)
agent-browser click @eXXX

# Wait 2 seconds, then extract
bash prompts/02-extract-likers.sh
```

### 4. Upload to Google Sheets (optional)

Requires [gws CLI](https://github.com/nicholasgasior/gws) authenticated with a Google account.

```bash
bash prompts/03-upload-gsheet.sh
```

## The Concept

**Signals** are clues that someone is interested in your topic:

| Signal | What it means |
|--------|--------------|
| Liked a post | Interested in the topic |
| Follows influencers | Learning about your market |
| Commented with a question | Has a problem to solve |
| Changed jobs | New leaders allocate budget in first 100 days |
| Company is hiring | Scaling, needs tools |

**Signal stacking**: one signal is noise. Three signals on the same person = warm lead.

## Browser Automation Tools (2026)

| Tool | What it is | Link |
|------|-----------|------|
| **Agent Browser** | CLI for AI agents, dashboard UI | [GitHub](https://github.com/vercel-labs/agent-browser) |
| **Puppeteer** | Google's browser control library | [pptr.dev](https://pptr.dev) |
| **Playwright** | Microsoft's cross-browser automation | [playwright.dev](https://playwright.dev) |
| **Stagehand** | Browserbase's AI-native framework | [GitHub](https://github.com/browserbase/stagehand) |
| **Browser Use** | Open-source, works with any AI | [GitHub](https://github.com/browser-use/browser-use) |
| **Chrome Auto Browse** | Google's built-in agent mode | Built into Chrome |
| **Claude Computer Use** | Anthropic's vision-based control | [anthropic.com](https://www.anthropic.com) |

## Anti-Detection Tips

| Risk | What to do |
|------|-----------|
| Account ban | Random delays (3-6s), max 4 pages per session |
| Credential leak | Profile folder = your login. Protect it. |
| Privacy (GDPR) | Only collect public information |
| Platform ToS | Stay within human-speed browsing |

**Rule**: if a human couldn't do it in the same time, you're going too fast.

## Example Prompt for AI Assistants

You don't need to write code. Tell your AI:

> "Go to my LinkedIn, open my latest post, and bring me a list of everyone who liked it — name, title, company. Save it as a CSV."

## License

MIT
