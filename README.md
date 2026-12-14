# Drug Patent Expiration Tracker by Ghost Reports

US drug patent and exclusivity expiry dates, Paragraph IV challenges and a computed cliff date per drug or biologic, from FDA files. Hosted JSON API and remote MCP server.

- Website: https://cliffs.ghostreports.com
- API docs: https://cliffs.ghostreports.com/api
- Remote MCP server (Streamable HTTP, stateless): `https://cliffs.ghostreports.com/mcp`
- MCP Registry name: `com.ghostreports/drug-patent-cliffs`
- **Free tier:** 10 API or MCP calls a day per network address, no key or sign-up. All web pages are free.

## What the data covers

- **Drugs (NDA):** patent and exclusivity records from the FDA Orange Book data files.
- **Biologics (BLA):** license, exclusivity and patent-list data from the FDA Purple Book.
- **Paragraph IV:** certifications from FDA's Paragraph IV certification list, linked to NDA numbers.
- **Cliff date:** per application, the latest listed patent or exclusivity expiry among marketed products, with the basis stated (for example, a specific patent or exclusivity code).
- **Listed companies:** application holders linked to SEC-listed companies by ticker, using SEC's company tickers file plus a curated list of subsidiaries and affiliates. The link can be incomplete or out of date.
- **Changes:** month-over-month updates, such as new patents, expiry corrections, Paragraph IV filings and first generic approvals.
- **Provenance:** every API response names its FDA source files, file dates and SHA-256 hashes.

Patent data in the Orange Book is submitted by application holders and is not verified by FDA. Actual generic or biosimilar entry can be earlier or later than any date shown because of litigation, settlements, patent term extensions, pediatric exclusivity and new listings. Not legal, regulatory or investment advice.

## REST API

| Endpoint | Returns |
| --- | --- |
| `GET /api/v1/search?q=eliquis` | Matching drugs and biologics (name, ingredient, NDA/BLA number, company) |
| `GET /api/v1/drug/{id}` or `GET /api/v1/drug/NDA202155` | Full record: patents, exclusivities, Paragraph IV, products, cliff date and basis, provenance |
| `GET /api/v1/cliffs?months=12` | Marketed applications whose cliff date falls in the next 1-120 months, in date order. `&no_generics=1`, `&limit=` (default 100, max 200) and `&offset=` |
| `GET /api/v1/company/{slug}` | All applications for one company |
| `GET /api/v1/ticker/{TICKER}` | Marketed applications linked to an SEC-listed company (for example PFE) |
| `GET /api/v1/changes` | Index of month-over-month updates; `?period=YYYY-MM-DD` returns one update |
| `GET /api/v1/freshness` | Data dates, hashes and whether FDA has published newer files (free, not metered) |
| `GET /api/v1/sources` | Source files and hashes (free, not metered) |

```bash
curl -s "https://cliffs.ghostreports.com/api/v1/drug/NDA202155"
```

Paid plans use an API key, sent as `Authorization: Bearer pc_live_...` or `X-API-Key`. Plans are listed at https://cliffs.ghostreports.com/pricing.

Free sample CSVs (25 rows each) are on the pricing page:
- https://cliffs.ghostreports.com/samples/drug-patent-cliffs-2027-2032-sample.csv
- https://cliffs.ghostreports.com/samples/paragraph-iv-linked-sample.csv

## MCP server

Endpoint: `https://cliffs.ghostreports.com/mcp` (Streamable HTTP, stateless). Same free allowance and keys as the REST API.

| Tool | What it does |
| --- | --- |
| `search_drugs` | Find drugs and biologics by brand name, ingredient, application number or company |
| `get_drug` | Full record for one application: patents, exclusivities, Paragraph IV, generic or biosimilar status, cliff date and basis, source hashes |
| `list_cliffs` | Marketed applications whose cliff date falls in the next N months (1-120), optionally only those with no approved generic yet |
| `get_changes` | Month-over-month changes; omit `period` for the index of updates |

### Cursor

Add to `~/.cursor/mcp.json` or `.cursor/mcp.json`. See [`mcp-config/cursor.mcp.json`](mcp-config/cursor.mcp.json).

```json
{
  "mcpServers": {
    "drug-patent-cliffs": {
      "url": "https://cliffs.ghostreports.com/mcp"
    }
  }
}
```

### Claude

In Claude, add a custom connector under **Customize > Connectors** with the URL `https://cliffs.ghostreports.com/mcp` and no sign-in for the free tier.

### curl

```bash
curl -sS https://cliffs.ghostreports.com/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"search_drugs","arguments":{"query":"eliquis"}}}'
```

## Examples

- [`examples/quickstart.sh`](examples/quickstart.sh): free REST calls with curl
- [`examples/mcp-tools.sh`](examples/mcp-tools.sh): MCP initialize, tools/list and tool calls with curl

## Links

- Home: https://cliffs.ghostreports.com
- API docs: https://cliffs.ghostreports.com/api
- Cliff lists by year: https://cliffs.ghostreports.com/cliffs
- Paragraph IV list: https://cliffs.ghostreports.com/paragraph-iv
- Listed companies: https://cliffs.ghostreports.com/tickers
- What changed: https://cliffs.ghostreports.com/changes
- Methodology: https://cliffs.ghostreports.com/methodology
- Sources and hashes: https://cliffs.ghostreports.com/sources
- Pricing: https://cliffs.ghostreports.com/pricing
- llms.txt: https://cliffs.ghostreports.com/llms.txt
- MCP Registry: https://registry.modelcontextprotocol.io/v0/servers?search=com.ghostreports/drug-patent-cliffs
- Terms: https://cliffs.ghostreports.com/terms
- Privacy: https://cliffs.ghostreports.com/privacy
- Contact: hello@ghostreports.com
- Sister product: [Ghost Reports](https://github.com/ghostreports/ghost-reports)

## License

The examples and config files in this repository are MIT licensed; see [LICENSE](LICENSE). This repository does not contain the service source code or the datasets. Use of the service and data is governed by the [Terms](https://cliffs.ghostreports.com/terms).
