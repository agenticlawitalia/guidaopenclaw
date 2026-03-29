# Installa una skill
clawhub install content-writer-pro
# Output: Installata content-writer-pro v2.1.0

# Lista skill installate
clawhub list --installed
# Output:
# content-writer-pro   v2.1.0   attiva
# sales-outreach       v3.0.0   attiva
# code-reviewer        v1.5.0   disattivata

# Aggiorna una skill
clawhub update content-writer-pro
# Output: Aggiornata content-writer-pro v2.1.0 -> v2.2.0

# Disattiva (senza disinstallare)
clawhub disable code-reviewer

# Rimuovi completamente
clawhub uninstall code-reviewer
