# Errore:
# [Telegram] 429 Too Many Requests: retry after 30

# Causa: troppi messaggi inviati in poco tempo
# Limite Telegram: ~30 msg/secondo per bot

# Fix temporaneo: aspetta il cooldown
# Fix permanente: configura il rate limiting
# in config/gateway.yaml (Cap. 10)
