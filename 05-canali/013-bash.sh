cd /home/openclaw

# Inizializza il repository
git init

# Configura .gitignore (FONDAMENTALE)
cat > .gitignore << 'EOF'
# Credenziali - MAI committare
.env
.env.*

# Memoria - troppo grande, troppo dinamica
memory/

# Dipendenze Node.js
node_modules/

# Log
*.log
EOF

# Primo commit
git add IDENTITY.md SOUL.md USER.md AGENTS.md TOOLS.md HEARTBEAT.md
git commit -m "v1: Setup iniziale workspace files"

# Dopo ogni modifica significativa
git add -A
git commit -m "v2: SOUL.md - calibrato tono su feedback Marco"
