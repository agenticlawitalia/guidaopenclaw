# Errore:
# [LLM] Error: context_length_exceeded
# Tokens: 210.000 / 200.000

# Causa: troppo contesto caricato (memoria + skills + prompt)

# Fix 1: riduci le Skills abilitate
clawhub list --installed
clawhub disable <skill-non-essenziale>

# Fix 2: limita la memoria caricata
# In MEMORY.md:
# max_context_tokens: 50000
# retrieval_strategy: "relevance"  # non "all"

# Fix 3: usa un modello con context più grande
# In .env:
# MODEL=claude-sonnet-4-20250514  # 200K context
# Oppure: MODEL=claude-sonnet     # 200K context

# Fix 4: tronca la conversazione
# L'agente dovrebbe automaticamente "riassumere"
# conversazioni lunghe. Se non lo fa, aggiungi
# in SOUL.md:
# "Dopo 20 messaggi, riassumi la conversazione
#  e ricomincia con il riassunto come contesto."
