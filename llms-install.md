# Tender Compliance & Bid Checker · BidMatch

Tender compliance and bid checker for Chinese-language tenders: extract starred mandatory clauses, qualification and scoring items, find each response in your bid with page or section refs, and flag omissions and deviations. Parsed locally.

## MCP configuration

```json
{
  "mcpServers": {
    "bidmatch": {
      "command": "npx",
      "args": ["-y", "tender-bid-checker-bidmatch-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
