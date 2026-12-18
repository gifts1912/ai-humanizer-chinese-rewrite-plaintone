# AI Humanizer & Chinese Rewrite · PlainTone

AI humanizer and Chinese rewrite: polish Chinese drafts by flagging machine-written sentences, saying why, and rewriting only those. Numbers, quotes and names are checked; exports Word with tracked changes. Detection runs locally.

## MCP configuration

```json
{
  "mcpServers": {
    "plaintone": {
      "command": "npx",
      "args": ["-y", "ai-humanizer-chinese-rewrite-plaintone-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
