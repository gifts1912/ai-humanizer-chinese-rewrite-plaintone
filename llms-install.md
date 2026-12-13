# AI Humanizer & Chinese Rewrite · PlainTone

AI humanizer and Chinese rewrite: flag sentences with machine-written patterns in Chinese text, say why, rewrite only those while numbers, quotes and names are checked, and export Word with tracked changes. Detection runs on your computer.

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
