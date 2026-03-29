# 1. Installa i server necessari
npm install -g @anthropic/mcp-server-todoist
npm install -g @anthropic/mcp-server-google-calendar

# 2. Configura le API key nel .env
echo 'TODOIST_API_KEY=xxx' >> .env
echo 'GOOGLE_CREDENTIALS_PATH=./credentials/google.json' >> .env

# 3. Registra i server nella configurazione
# (vedi Cap. 8 per il dettaglio)

# 4. Testa la connessione
npm run test:mcp
# Output:
# [MCP] todoist: connesso (3 tool disponibili)
# [MCP] google-calendar: connesso (5 tool disponibili)
