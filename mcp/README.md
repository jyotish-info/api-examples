# MCP server: connect JYOTISH.info to an AI client

Remote MCP server, Streamable HTTP: `https://api.jyotish.info/mcp`
Auth: your API key in the `x-api-key` header (free key: <https://api.jyotish.info/console>).
31 read-only tools: birth chart, divisional charts, Vimshottari / Yogini / Ashtottari / Chara dasha, panchang, muhurat, transits, kundali milan and porutham, doshas, yogas, shadbala, ashtakavarga, KP, Jaimini, varshaphal, numerology, place search, chart image, usage.

Listed in the official [MCP Registry](https://registry.modelcontextprotocol.io/v0/servers?search=info.jyotish) as `info.jyotish/astrology-api` and on [Glama](https://glama.ai/mcp/connectors/info.jyotish/astrology-api).

## Claude Code

```bash
claude mcp add --transport http jyotish https://api.jyotish.info/mcp --header "x-api-key: YOUR_KEY"
```

## Cursor

Put [`cursor-mcp.json`](cursor-mcp.json) in `~/.cursor/mcp.json` (or `.cursor/mcp.json` in a project) and replace `YOUR_KEY`.

## VS Code

Put [`vscode-mcp.json`](vscode-mcp.json) in `.vscode/mcp.json`. VS Code asks for the key the first time and stores it for you, so it never sits in the file.

## Other clients

Any client that speaks Streamable HTTP and can send a header works with the URL and header above. The tool list (`tools/list`) answers without a key, so you can inspect the tools before signing up.

Try asking: *"What is the panchang in Chandigarh tomorrow?"* or *"Make a kundali for 15 May 1990, 10:30, Chandigarh, and tell me the running dasha."*
