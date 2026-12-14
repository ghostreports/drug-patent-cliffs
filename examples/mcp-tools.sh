#!/usr/bin/env bash
# Call the Drug Patent Expiration Tracker remote MCP server (Streamable HTTP, stateless) with curl.
set -euo pipefail
MCP="${CLIFFS_MCP:-https://cliffs.ghostreports.com/mcp}"
H=(-H "Content-Type: application/json" -H "Accept: application/json, text/event-stream")

echo "== initialize"
curl -sS "$MCP" "${H[@]}" -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-03-26","capabilities":{},"clientInfo":{"name":"curl","version":"1"}}}'

echo "== tools/list"
curl -sS "$MCP" "${H[@]}" -d '{"jsonrpc":"2.0","id":2,"method":"tools/list"}'

echo "== search_drugs"
curl -sS "$MCP" "${H[@]}" -d '{"jsonrpc":"2.0","id":3,"method":"tools/call","params":{"name":"search_drugs","arguments":{"query":"eliquis"}}}'

echo "== list_cliffs (next 6 months, no approved generic yet)"
curl -sS "$MCP" "${H[@]}" -d '{"jsonrpc":"2.0","id":4,"method":"tools/call","params":{"name":"list_cliffs","arguments":{"months":6,"no_generics":true,"limit":10}}}'
