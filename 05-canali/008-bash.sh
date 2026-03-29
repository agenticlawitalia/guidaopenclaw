# WhatsApp richiede un account Business e accesso alle Cloud API
npm install -g @mcp/whatsapp-server

# Configura in .env
WHATSAPP_TOKEN=EAAx...
WHATSAPP_PHONE_ID=123456789

# Registra in OpenClaw
openclaw mcp add whatsapp --config '{
  "token": "$WHATSAPP_TOKEN",
  "phoneId": "$WHATSAPP_PHONE_ID"
}'
