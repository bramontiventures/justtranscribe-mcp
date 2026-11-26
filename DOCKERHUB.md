# JustTranscribe MCP server

[JustTranscribe](https://justtranscribe.ai) turns audio, video and public links (YouTube, TikTok, Instagram, Facebook, Google Drive) into accurate, timestamped text in 59 languages. This image runs its MCP server, so Claude, Cursor, VS Code or any MCP client can transcribe a link or a past recording and get the text back in the chat.

It transcribes the audio itself, so it works on videos without captions.

## Run it

Get an API key at [justtranscribe.ai/api-keys](https://justtranscribe.ai/api-keys) (a free account is enough), then:

```bash
docker run -i --rm -e JUSTTRANSCRIBE_API_KEY=jt_live_... justtranscribe/justtranscribe-mcp
```

MCP client config:

```json
{
  "mcpServers": {
    "justtranscribe": {
      "command": "docker",
      "args": ["run", "-i", "--rm", "-e", "JUSTTRANSCRIBE_API_KEY", "justtranscribe/justtranscribe-mcp"],
      "env": { "JUSTTRANSCRIBE_API_KEY": "jt_live_..." }
    }
  }
}
```

No Docker needed? Connect to the hosted server instead: `https://justtranscribe.ai/api/mcp` (sign-in with OAuth, no key). Setup for Claude, ChatGPT and Cursor: [justtranscribe.ai/mcp](https://justtranscribe.ai/mcp).

## Tools

- `transcribe_url`: transcribe a public link and wait for the text
- `get_transcript`: text, segments and analysis of a transcript
- `list_transcripts`: your recent transcripts
- `export_transcript`: SRT, VTT, TXT, Markdown or CSV
- `delete_transcript`
- `get_account`: plan and limits

Plans and limits: [justtranscribe.ai/pricing](https://justtranscribe.ai/pricing). Source: [github.com/bramontiventures/justtranscribe-mcp](https://github.com/bramontiventures/justtranscribe-mcp) (MIT).
