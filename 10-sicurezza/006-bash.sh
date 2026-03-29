# .env - BUONA pratica
TODOIST_API_KEY=${TODOIST_API_KEY}
OPENAI_API_KEY=${OPENAI_API_KEY}
# Le variabili vengono da un secrets manager esterno

# .env - CATTIVA pratica (MAI fare cosi')
TODOIST_API_KEY=abc123def456ghi789jkl012
# Key hardcoded = key compromessa
