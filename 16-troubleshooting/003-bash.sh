# Errore:
# EACCES: permission denied, open 'workspace/memory/daily/...'

# Fix: correggi i permessi
chmod -R 755 workspace/
chown -R $USER:$USER workspace/

# Verifica:
ls -la workspace/memory/
# Tutti i file devono essere di proprietà del tuo utente
