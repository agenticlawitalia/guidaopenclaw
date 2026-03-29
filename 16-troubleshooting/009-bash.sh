# Errore nei log:
# [MCP] Error -32602: Invalid params for todoist_create_task

# Causa: l'agente ha passato parametri sbagliati
# Diagnosi: abilita il logging dettagliato
# In config/logging.yaml:
#   log_mcp_calls: true
#   log_reasoning: true

# Riavvia e riprova. Nei log vedrai:
# - I parametri che l'agente ha generato
# - Lo schema che il server si aspettava
# - La mismatch tra i due

# Fix: se il problema è ricorrente, aggiungi
# istruzioni in TOOLS.md su come usare il tool
