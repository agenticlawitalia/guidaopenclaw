# Errore:
# [FAIL] LLM API non raggiungibile
# Dettaglio: 401 Unauthorized

# Diagnosi:
cat .env | grep API_KEY
# Verifica che:
# 1. La key non ha spazi o newline alla fine
# 2. La key è quella corretta (non scaduta)
# 3. Il prefisso è giusto (sk- per OpenAI, ecc.)

# Fix: riscrivi la key pulita
echo 'ANTHROPIC_API_KEY=sk-ant-xxxx' > .env.tmp
mv .env.tmp .env
npm run health-check
