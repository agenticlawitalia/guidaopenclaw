# Passo 1: testa la connessione
npm run test:mcp
# Output atteso:
# [MCP] todoist: connesso (3 tool)
# [MCP] calendar: ERRORE - timeout dopo 10s

# Passo 2: testa il server isolatamente
npx -y @anthropic/mcp-server-todoist
# Se non parte, manca la API key nel .env

# Passo 3: verifica la configurazione
cat config/mcp-servers.yaml
# Errori comuni:
# - Indentazione YAML sbagliata
# - Nome variabile .env diverso da quello nel YAML
# - Path del command sbagliato

# Passo 4: verifica la API key del servizio
# Prova a usare la API key direttamente:
curl -H "Authorization: Bearer $TODOIST_API_KEY" \
  https://api.todoist.com/rest/v2/tasks
# Se 401 -> key sbagliata o scaduta
