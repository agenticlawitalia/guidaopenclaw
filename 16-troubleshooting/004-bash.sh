# Passo 1: verifica che il processo sia attivo
npm run start:telegram
# Se esce subito, guarda l'errore

# Passo 2: testa il token
curl https://api.telegram.org/bot<TOKEN>/getMe
# Risposta attesa: {"ok":true,"result":{"id":...}}
# Se "ok":false -> il token è sbagliato

# Passo 3: verifica webhook conflict
# Se hai configurato un webhook in precedenza,
# il polling non funzionerà
curl https://api.telegram.org/bot<TOKEN>/deleteWebhook
# Poi riavvia: npm run start:telegram

# Passo 4: verifica che il bot non sia bloccato
# Su Telegram: cerca il bot -> /start
# Se non risponde, controlla i log
tail -20 logs/agent.log
