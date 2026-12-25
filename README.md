# RAMen connector (MCP)

[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-matthewleibel-ramen-mcp-22aef46c/badge.svg)](https://www.tensorblock.co/mcp/servers/github-matthewleibel-ramen-mcp-22aef46c)

[![RAMen MCP connector](https://glama.ai/mcp/connectors/io.github.MatthewLeibel/ramen/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.MatthewLeibel/ramen)

[RAMen](https://getramenai.com) is one memory for all your AI apps: it saves what you tell them and looks it up when
it matters, with a receipt for every note. Long chats can be saved and continued fresh, in any app.

This repository connects RAMen to Gemini CLI and Google Antigravity (one line each, sign-in in the browser), and to any
app that runs MCP servers on your computer: Claude Desktop, Cursor, VS Code, Windsurf, Zed, Cline, Codex and others.
Everything goes to RAMen's hosted service. No dependencies.

## 1. Get a license key

Get a free key at [getramenai.com](https://getramenai.com). RAMen Free: 50 notes, 3 must-know facts, 3 chat saves a
month and 2 apps. RAMen Pro: $1.99 a month, with a 14-day trial.

## 2. Add it to your app

Gemini CLI: install it, then type `/mcp auth ramen` in Gemini CLI and sign in in the browser.

```
gemini extensions install https://github.com/MatthewLeibel/ramen-mcp
```

Google Antigravity: install it, then sign in in the browser when the plugin asks.

```
agy plugin install https://github.com/MatthewLeibel/ramen-mcp
```

Claude Desktop (`claude_desktop_config.json`), Cursor (`.cursor/mcp.json`), Windsurf, Cline and most others:

```json
{
  "mcpServers": {
    "ramen": {
      "command": "npx",
      "args": ["-y", "github:MatthewLeibel/ramen-mcp"],
      "env": { "RAMEN_LICENSE_KEY": "your RAMen license key" }
    }
  }
}
```

VS Code (`.vscode/mcp.json`) uses `"servers"` in place of `"mcpServers"`.

Codex (`~/.codex/config.toml`):

```toml
[mcp_servers.ramen]
command = "npx"
args = ["-y", "github:MatthewLeibel/ramen-mcp"]
env = { RAMEN_LICENSE_KEY = "your RAMen license key" }
```

Claude Code: `claude mcp add ramen -e RAMEN_LICENSE_KEY=your-key -- npx -y github:MatthewLeibel/ramen-mcp`, or
install the [RAMen plugin](https://github.com/MatthewLeibel/ramen-plugins).

Apps that connect to remote MCP servers themselves (claude.ai, ChatGPT and others) don't need this package: add
`https://ramen-online.matthewsleibel.workers.dev/mcp` and sign in with your key in the browser.

The apps that start this package with `npx` need Node.js 18.18 or later. Gemini CLI and Antigravity connect straight to
RAMen and run nothing from it.

## Tools

| Tool | What it does |
| --- | --- |
| `recall` | Looks up what RAMen knows that matters to your message |
| `remember` | Saves a note, with your own words as its receipt |
| `forget` | Deletes notes about something you name |
| `memory_status` | Shows what RAMen keeps and what your plan includes |
| `save_thread` | Saves a long chat (goal, decisions, open items, drafts) to continue later |
| `resume_thread` | Continues a saved chat in a fresh one |
| `recall_thread` | Finds a detail in a saved chat |

See, edit and delete everything on your RAMen page: [ramen-online.matthewsleibel.workers.dev/app](https://ramen-online.matthewsleibel.workers.dev/app).

More from RAMen: [free tools](https://getramenai.com/tools/) that turn an answer from ChatGPT, Claude or Gemini into a Word
file, a PDF, an Excel table, slides, a calendar or flashcards, right in your browser.

## Settings

| Variable | |
| --- | --- |
| `RAMEN_LICENSE_KEY` | Your RAMen license key (required) |
| `RAMEN_APP` | The app name on your notes' receipts. By default, the name your app gives itself |
| `RAMEN_DEBUG` | Set to `1` for more messages (on stderr) |

Without a key, the connector still starts and lists RAMen's tools; using one tells you to add your key.

The sign-in is saved in `~/.config/ramen-mcp` (on Windows, `%APPDATA%\ramen-mcp`), readable only by you, so the key
is sent to RAMen once per app and not on every start.

## Privacy

Your key and your requests go only to RAMen. RAMen never receives your full conversations, only what your AI saves
or looks up. Privacy policy: [getramenai.com/privacy.html](https://getramenai.com/privacy.html).
Support: support@getramenai.com.

## Test

`npm run test:offline` checks the connector without a key or network (it starts, lists the 7 tools and asks for the key on use); CI runs it on Node 18 to 24, and checks the extension files with Gemini CLI's own validator. `RAMEN_LICENSE_KEY=your-key npm test` starts the connector, lists the tools and runs two read-only tools against RAMen.

## License

MIT, for this connector. RAMen's hosted service is not open source.
