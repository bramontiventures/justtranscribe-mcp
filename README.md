# justtranscribe-mcp

[![JustTranscribe MCP connector](https://glama.ai/mcp/connectors/io.github.bramontiventures/justtranscribe-mcp/badges/score.svg)](https://glama.ai/mcp/connectors/io.github.bramontiventures/justtranscribe-mcp)
[![justtranscribe-mcp MCP server](https://glama.ai/mcp/servers/bramontiventures/justtranscribe-mcp/badges/score.svg)](https://glama.ai/mcp/servers/bramontiventures/justtranscribe-mcp)

MCP server for [JustTranscribe](https://justtranscribe.ai) — **transcribe
YouTube, TikTok, Instagram, Facebook and audio links into timestamped text**
from Claude, ChatGPT, Cursor or any MCP client. Paste a link in the chat and
get the transcript back; export SRT, VTT, TXT, Markdown or CSV; pull the AI
breakdown of a social video.

**How it differs from YouTube-caption MCP servers:** it transcribes the
**audio itself** with a speech-to-text model, so it works on videos that have
**no captions**, on TikTok and Instagram Reels, and on Spanish and Portuguese
with any accent. 59 languages are detected automatically; speakers are
labelled when two or more people talk.

Four ways to use it — all with the same account and limits:

| | How | For |
|---|---|---|
| **ChatGPT** | Search **JustTranscribe** in ChatGPT's plugin directory | ChatGPT users — sign in, no key |
| **Claude** | Add **JustTranscribe** from Claude's connectors directory, or the remote server `https://justtranscribe.ai/api/mcp` | Claude.ai and Claude Desktop — OAuth sign-in, no key |
| **Hosted MCP** `https://justtranscribe.ai/api/mcp` | Streamable HTTP | Claude Code, Cursor, VS Code, any client with remote servers |
| **This package** `npx justtranscribe-mcp` | stdio | Claude Desktop and other stdio-only clients (API key) |

## Setup

1. Create a free API key at **https://justtranscribe.ai/api-keys** (a free
   account works, no card).
2. Add the server to your client.

**Claude Desktop** (`claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "justtranscribe": {
      "command": "npx",
      "args": ["-y", "justtranscribe-mcp"],
      "env": { "JUSTTRANSCRIBE_API_KEY": "jt_live_..." }
    }
  }
}
```

**Claude Code** (hosted variant — no install):

```bash
claude mcp add --transport http justtranscribe https://justtranscribe.ai/api/mcp \
  --header "Authorization: Bearer jt_live_..."
```

**Cursor** (`~/.cursor/mcp.json`) or any client that takes a remote URL:

```json
{
  "mcpServers": {
    "justtranscribe": { "url": "https://justtranscribe.ai/api/mcp" }
  }
}
```


## Claude Code plugin

This repo is also a Claude Code plugin. It runs this package as a local
MCP server and adds a `transcribe` skill that knows the limits and the
export formats.

```
/plugin marketplace add anthropics/claude-plugins-community
/plugin install justtranscribe@claude-community
```

Set your key once (create one free at https://justtranscribe.ai/api-keys)
and restart Claude Code:

```bash
export JUSTTRANSCRIBE_API_KEY=jt_live_...
```

Then:

```
/justtranscribe:transcribe https://www.youtube.com/watch?v=jNQXAC9IVRw
```

Prefer signing in to pasting a key? Use the hosted server directly instead
of the plugin — `claude mcp add --transport http justtranscribe
https://justtranscribe.ai/api/mcp` — which runs an OAuth sign-in. (A
plugin's `.mcp.json` only loads local stdio servers, so the plugin ships
the npx variant.)

To try the plugin before it is listed, clone this repo and run
`claude --plugin-dir ./justtranscribe-mcp`.

## Tools

- `transcribe_url` — start transcribing a public video/audio link (YouTube,
  TikTok, Instagram, Facebook, Pinterest, Google Drive). Returns an id;
  processing takes minutes.
- `get_transcript` — poll by id; returns the full text once complete
  (optionally timestamped segments and the AI analysis).
- `list_transcripts` — the account's transcripts, newest first.
- `export_transcript` — TXT, SRT, VTT, Markdown or CSV as text.
- `delete_transcript` — permanently remove a transcript and its media.
- `get_account` — identify the key's account and limits.

## Limits

Public links only (no private or login-required videos, no live streams). The
server enforces the same limits as the app and the
[REST API](https://justtranscribe.ai/developers). Free: 2 new transcripts every
24 hours and the first 60 minutes of each recording. Pro (US$4.99 a month, see
[pricing](https://justtranscribe.ai/pricing)): no daily limit and whole
recordings up to 300 minutes. Free accounts can start 3 new transcripts per
hour (Pro: 20). On every plan: 120 requests/minute per key.
File upload isn't possible over MCP — use the app or the REST API.

## Environment

- `JUSTTRANSCRIBE_API_KEY` (required) — your `jt_live_…` key.
- `JUSTTRANSCRIBE_API_URL` (optional) — API origin override; defaults to
  `https://justtranscribe.ai`.

MIT © Bramonti Ventures · Docs: https://justtranscribe.ai/mcp
