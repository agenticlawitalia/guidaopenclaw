# Sintomo: l'agente risponde "non posso creare task"
# anche se Todoist è configurato

# Causa 1: tool non elencato in TOOLS.md
cat workspace/TOOLS.md
# Verifica che il server MCP sia menzionato

# Causa 2: l'agente non "vede" il tool
npm run debug:tools
# Output: lista di tutti i tool disponibili
# Se il tool manca, il server non è registrato

# Causa 3: il prompt dell'utente non è chiaro
# Prova: "Crea un task in Todoist: comprare il latte"
# Invece di: "ricordami di comprare il latte"
# Il messaggio esplicito aiuta l'agente a scegliere
# il tool giusto
