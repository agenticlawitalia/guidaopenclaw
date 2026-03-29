# Errore tipico:
npm ERR! code ERESOLVE
npm ERR! ERESOLVE unable to resolve dependency tree

# Soluzione 1: forza la risoluzione
npm install --legacy-peer-deps

# Soluzione 2: pulisci la cache
npm cache clean --force
rm -rf node_modules package-lock.json
npm install

# Soluzione 3: verifica versione Node.js
node --version
# Se < 18.0.0, aggiorna Node.js
