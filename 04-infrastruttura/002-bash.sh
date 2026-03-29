# 1. Crea la directory e il file .env
mkdir openclaw && cd openclaw
cp .env.example .env   # edita con le tue API key

# 2. Lancia
docker compose up -d

# 3. Verifica
docker compose logs -f
