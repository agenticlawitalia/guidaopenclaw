# Passo 1: verifica il token
# Discord Developer Portal -> Application -> Bot -> Reset Token
# Copia il nuovo token nel .env

# Passo 2: verifica i permessi (intents)
# Discord Developer Portal -> Application -> Bot
# Abilita: MESSAGE CONTENT INTENT (obbligatorio)
# Abilita: SERVER MEMBERS INTENT (se serve)

# Passo 3: verifica che il bot sia nel server
# Discord Developer Portal -> OAuth2 -> URL Generator
# Scope: bot, applications.commands
# Permissions: Send Messages, Read Message History
# Usa l'URL generato per invitare il bot

# Passo 4: controlla i log
grep "discord" logs/agent.log | tail -20
# Errori comuni:
# - "Missing Access" -> permessi mancanti nel server
# - "Unknown Channel" -> il canale in AGENTS.md non esiste
# - "Invalid Token" -> token scaduto o sbagliato
