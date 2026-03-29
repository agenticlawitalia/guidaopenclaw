# Riavvia OpenClaw per caricare la nuova configurazione
sudo systemctl restart openclaw

# Verifica che il gateway sia attivo
openclaw gateway status
# Output atteso: Gateway running on 127.0.0.1:18789

# Vai su Telegram e invia un messaggio al tuo bot
# Se tutto funziona, il bot risponde entro 5-10 secondi
