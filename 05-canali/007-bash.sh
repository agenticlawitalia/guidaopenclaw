# Installa il server MCP per Slack
npm install -g @mcp/slack-server

# Configura in .env
SLACK_BOT_TOKEN=xoxb-...
SLACK_SIGNING_SECRET=abc123...

# Registra in OpenClaw
openclaw mcp add slack --config '{
  "botToken": "$SLACK_BOT_TOKEN",
  "signingSecret": "$SLACK_SIGNING_SECRET",
  "channels": ["C01ABC", "C02DEF"]
}'
