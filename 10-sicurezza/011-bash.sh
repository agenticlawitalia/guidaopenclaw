# Cerca errori nelle ultime 24 ore
grep "error" logs/agent.log | tail -20

# Conta richieste per utente (top 10)
cat logs/agent.log | jq '.user_id' | sort | uniq -c | \
    sort -rn | head -10

# Costo totale oggi
cat logs/agent.log | jq 'select(.cost_eur != null) | \
    .cost_eur' | paste -sd+ | bc
# Output: 3.45

# Chiamate MCP fallite
cat logs/agent.log | jq 'select(.event == "mcp_call" \
    and .result == "error")'
