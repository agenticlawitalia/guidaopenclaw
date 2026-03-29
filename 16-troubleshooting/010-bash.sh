# Passo 1: verifica che la memoria esista
ls workspace/memory/daily/
# Se vuoto: il flush non funziona

# Passo 2: verifica MEMORY.md
cat workspace/MEMORY.md
# Deve contenere istruzioni su COSA memorizzare

# Passo 3: verifica i log di flush
grep "memory" logs/agent.log | tail -10
# Errori comuni:
# - "Permission denied" -> permessi directory
# - "No content to flush" -> soglia troppo alta

# Passo 4: forza un flush manuale
npm run memory:flush
# Poi verifica:
ls workspace/memory/daily/
cat workspace/memory/daily/$(date +%Y-%m-%d).md
