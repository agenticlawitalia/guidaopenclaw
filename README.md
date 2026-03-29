# OpenClaw — Code Samples

Tutti i **126 esempi di codice** del libro *OpenClaw — Guida completa agli agenti AI autonomi*, estratti automaticamente e organizzati per capitolo.

Ogni cartella corrisponde a un capitolo del libro; ogni file contiene un singolo blocco di codice, nell'ordine in cui appare nel testo. I file sono pronti per essere copiati, adattati e usati nei tuoi progetti.

## Formati inclusi

- **YAML** (`.yaml`) — configurazione agente, Skills, docker-compose
- **Bash** (`.sh`) — comandi di installazione, deploy, diagnostica
- **JSON** (`.json`) — schema MCP, tool definition, JSON-RPC
- **TypeScript** (`.ts`) — server MCP custom
- **Markdown** (`.md`) — system prompt, identità agente, template
- **INI** (`.ini`) — configurazione Nginx e servizi
- **Snippet** (`.txt`) — output di esempio, pseudo-codice, frammenti misti

## Indice dettagliato

### `03-architettura/` — Architettura a cinque livelli (8 file)

| File | Descrizione |
|---|---|
| `001-yaml.yaml` | Payload webhook Telegram — messaggio utente in arrivo |
| `002-yaml.yaml` | Formato interno OpenClaw normalizzato da diversi canali |
| `003-yaml.yaml` | Richiesta tool: cerca lead in Airtable con filtro |
| `004-yaml.yaml` | Risposta tool: risultati records trovati su Airtable |
| `005-markdown.md` | Memory log aggiornato con richiesta e risultati |
| `006-bash.sh` | Configurazione `.env` con credenziali Telegram e Discord |
| `007-markdown.md` | Ruoli utenti autorizzati (admin, operator, viewer) |
| `008-yaml.yaml` | Request/response JSON-RPC per tool call MCP |

### `04-infrastruttura/` — Installazione e deploy (15 file)

| File | Descrizione |
|---|---|
| `001-yaml.yaml` | Docker Compose per OpenClaw con volumi e variabili |
| `002-bash.sh` | Setup iniziale: mkdir, `.env`, `docker compose up` |
| `003-bash.sh` | Installazione Ollama e download modello Llama 3.1 |
| `004-bash.sh` | Variabili `.env` per Ollama locale |
| `005-bash.sh` | Generazione chiave SSH Ed25519 |
| `006-bash.sh` | Visualizzazione chiave pubblica SSH |
| `007-bash.sh` | Creazione utente `openclaw` su server remoto |
| `008-snippet.txt` | Configurazione `sshd_config` sicura |
| `009-bash.sh` | Firewall UFW e riavvio SSH |
| `010-bash.sh` | Aggiornamento sistema e installazione Node.js v22 |
| `011-bash.sh` | Installazione globale OpenClaw e onboard |
| `012-bash.sh` | Creazione file service systemd |
| `013-ini.ini` | Unit file systemd per servizio OpenClaw |
| `014-bash.sh` | Abilitazione e avvio servizio con systemd |
| `015-bash.sh` | Health check diagnostico del sistema |

### `05-canali/` — Canali di messaggistica (13 file)

| File | Descrizione |
|---|---|
| `001-bash.sh` | `.env` con token Telegram e user ID autorizzato |
| `002-bash.sh` | Verifica gateway e test connessione Telegram |
| `003-snippet.txt` | Comandi BotFather per configurare il bot |
| `004-snippet.txt` | Struttura server Discord con categorie e agenti |
| `005-bash.sh` | `.env` Discord: token e canali IDs |
| `006-markdown.md` | Routing canali Discord con personalità specifiche |
| `007-bash.sh` | Installazione server MCP per Slack |
| `008-bash.sh` | Setup WhatsApp Business Cloud API |
| `009-markdown.md` | Tono comunicazione: professionale e amichevole |
| `010-markdown.md` | Tone guida: diretto, concreto, senza fronzoli |
| `011-markdown.md` | Limiti etici dell'agente |
| `012-yaml.yaml` | Schedule automazioni: briefing mattutino e task check |
| `013-bash.sh` | Init git repo con `.gitignore` per credenziali |

### `06-memoria/` — Sistema di memoria (5 file)

| File | Descrizione |
|---|---|
| `001-snippet.txt` | Esempio stile comunicazione dell'agente |
| `002-snippet.txt` | Regole tono: max 3 paragrafi, emoji moderate |
| `003-snippet.txt` | Direttività: preciso, senza fronzoli, con limiti etici |
| `004-yaml.yaml` | Schedule memory flush: briefing, task check, report |
| `005-snippet.txt` | Query memoria per ricordare decisioni passate |

### `07-skills/` — Skills e ClawHub (7 file)

| File | Descrizione |
|---|---|
| `001-bash.sh` | Ricerca skill su ClawHub per keyword con rating |
| `002-bash.sh` | Gestione skill: install, list, update, disable, uninstall |
| `003-snippet.txt` | Installazione skill da ClawHub |
| `004-snippet.txt` | Lista skill abilitate e configurazione `TOOLS.md` |
| `005-yaml.yaml` | Metadata skill personalizzata con dipendenze |
| `006-snippet.txt` | Query memoria per decisioni precedenti |
| `007-bash.sh` | Dev test, validate e publish su ClawHub |

### `08-mcp/` — Model Context Protocol (14 file)

| File | Descrizione |
|---|---|
| `001-json.json` | Request MCP: crea task su Todoist |
| `002-json.json` | Response MCP: task creato con ID e status |
| `003-json.json` | Response errore MCP: parametro obbligatorio mancante |
| `004-bash.sh` | Installazione server MCP: Todoist, Calendar, filesystem |
| `005-bash.sh` | Deploy server MCP Airtable con Docker |
| `006-yaml.yaml` | Configurazione YAML server MCP con variabili ambiente |
| `007-json.json` | Request MCP: crea task Todoist con parametri |
| `008-json.json` | Request MCP: cerca record Airtable per cliente |
| `009-json.json` | Response MCP: record cliente con email e canale |
| `010-json.json` | Request MCP: invio email con allegato PDF |
| `011-typescript.ts` | Server MCP custom in TypeScript per gestionale |
| `012-yaml.yaml` | Configurazione server MCP gestionale con database |
| `013-json.json` | Request MCP: lista tool disponibili |
| `014-json.json` | Response MCP: tool disponibili con schema input |

### `09-workflow/` — Workflow SWIFT (13 file)

| File | Descrizione |
|---|---|
| `001-snippet.txt` | `IDENTITY.md` — nome, ruolo, background |
| `002-snippet.txt` | `SOUL.md` — principi guida, tono, regole |
| `003-snippet.txt` | `AGENTS.md` — routing canali e specializzazione |
| `004-snippet.txt` | `TOOLS.md` — skills abilitate e server MCP |
| `005-yaml.yaml` | `HEARTBEAT.md` — schedule riepilogo e reminder |
| `006-bash.sh` | Setup Telegram bot e avvio gateway |
| `007-bash.sh` | Installazione server MCP Todoist e Calendar |
| `008-bash.sh` | Installazione skill sales-outreach e proposal |
| `009-snippet.txt` | `SOUL.md` v2 — correzioni post-osservazione tono |
| `010-bash.sh` | Verifica memory e test conversazione cross-sessione |
| `011-bash.sh` | Suite test: saluto, qualificazione, obiezione |
| `012-bash.sh` | Stress test 50 conversazioni con metriche e costo |
| `013-snippet.txt` | Flowchart architettura: Telegram → OpenClaw → tools |

### `10-sicurezza/` — Sicurezza e compliance (12 file)

| File | Descrizione |
|---|---|
| `001-snippet.txt` | Attacco prompt injection: tentativo ignorare istruzioni |
| `002-snippet.txt` | HTML comment injection per esfiltrare credenziali |
| `003-snippet.txt` | Protezione credenziali: regex detection API key |
| `004-yaml.yaml` | Filtri input: injection detector, HTML stripper |
| `005-yaml.yaml` | Filtri output: credential leak detector, PII redaction |
| `006-bash.sh` | Best practice `.env`: non hardcodare API key |
| `007-yaml.yaml` | Rate limiting: max request, token, costo giornaliero |
| `008-yaml.yaml` | Firewall: whitelist user/IP, blacklist utenti |
| `009-yaml.yaml` | Configurazione logging: livello, destinazioni, audit |
| `010-yaml.yaml` | Esempio log entry JSON con timestamp e risultato |
| `011-bash.sh` | Analisi log: ricerca errori, conteggio, costo totale |
| `012-yaml.yaml` | Configurazione GDPR: data retention, comandi privacy |

### `11-template/` — Template agenti pronti all'uso (15 file)

| File | Descrizione |
|---|---|
| `001-bash.sh` | Installazione template da ClawHub e personalizzazione |
| `002-snippet.txt` | 🗂 **Project Manager** — `IDENTITY.md`: Clara, organizzata |
| `003-snippet.txt` | 🗂 **Project Manager** — `SOUL.md`: principi e comunicazione |
| `004-yaml.yaml` | 🗂 **Project Manager** — `HEARTBEAT.md`: standup e report |
| `005-snippet.txt` | 💼 **Sales Agent** — `IDENTITY.md`: Marco, consultivo |
| `006-snippet.txt` | 💼 **Sales Agent** — `SOUL.md`: qualificazione BANT, scoring |
| `007-snippet.txt` | 💼 **Sales Agent** — `TOOLS.md`: skills e MCP per CRM |
| `008-yaml.yaml` | 💼 **Sales Agent** — `HEARTBEAT.md`: morning review |
| `009-snippet.txt` | 🎧 **Customer Support** — `IDENTITY.md`: Sara, empatica |
| `010-snippet.txt` | 🎧 **Customer Support** — `SOUL.md`: SLA, escalation |
| `011-snippet.txt` | 🎧 **Customer Support** — `TOOLS.md`: Zendesk, Notion |
| `012-yaml.yaml` | 🎧 **Customer Support** — `HEARTBEAT.md`: ticket reminder |
| `013-snippet.txt` | ⚙️ **DevOps** — `IDENTITY.md`: Atlas, tecnico, proattivo |
| `014-snippet.txt` | ⚙️ **DevOps** — `SOUL.md`: uptime, incident severity |
| `015-yaml.yaml` | ⚙️ **DevOps** — `HEARTBEAT.md`: health check 5min |

### `12-esercizi/` — Esercizi guidati (4 file)

| File | Descrizione |
|---|---|
| `001-snippet.txt` | Esercizio memoria: previsioni meteo Roma |
| `002-snippet.txt` | Esercizio memoria: password WiFi ufficio salvata |
| `003-bash.sh` | Esercizio memoria: lettura profilo da memory store |
| `004-snippet.txt` | Esercizio Discord: routing agenti per canale |

### `14-commercializzazione/` — Business e pricing (2 file)

| File | Descrizione |
|---|---|
| `001-snippet.txt` | Caso d'uso: assistente AI per studio dentistico |
| `002-snippet.txt` | Timeline deployment: setup, fine-tuning, go-live |

### `15-faq/` — Domande frequenti (1 file)

| File | Descrizione |
|---|---|
| `001-bash.sh` | Aggiornamento OpenClaw: git pull, npm install, check |

### `16-troubleshooting/` — Risoluzione problemi (13 file)

| File | Descrizione |
|---|---|
| `001-bash.sh` | Fix `ERESOLVE` npm: `--legacy-peer-deps` e cache clean |
| `002-bash.sh` | Fix LLM 401 Unauthorized: verifica API key |
| `003-bash.sh` | Fix permessi file: `chmod 755` e `chown` workspace |
| `004-bash.sh` | Fix Telegram bot non risponde: test token e polling |
| `005-bash.sh` | Fix Discord bot: reset token, intents, permessi |
| `006-bash.sh` | Fix Telegram 429 Too Many Requests: rate limiting |
| `007-bash.sh` | Fix MCP connessione: test isolato e config YAML |
| `008-bash.sh` | Fix tool non disponibile: verifica `TOOLS.md` |
| `009-bash.sh` | Fix MCP params invalid: logging dettagliato |
| `010-bash.sh` | Fix memory flush: verifica directory e permessi |
| `011-bash.sh` | Fix `context_length_exceeded`: ridurre skills/memoria |
| `012-snippet.txt` | Fix log troppo verbosi: filtraggio livelli log |
| `013-snippet.txt` | Fix `SOUL.md` generico: aggiungere esempi concreti |

### `appendici/` — Risorse aggiuntive (4 file)

| File | Descrizione |
|---|---|
| `001-snippet.txt` | Struttura workspace: IDENTITY, SOUL, AGENTS, TOOLS |
| `002-yaml.yaml` | Configurazione MCP: Todoist, Calendar, Airtable |
| `003-markdown.md` | `IDENTITY.md` agente Leo: commerciale IT italiano |
| `004-markdown.md` | `SOUL.md` agente Leo: tono, regole, valori |

## Struttura

```
code-samples/
├── 03-architettura/
│   ├── 001-yaml.yaml
│   ├── 002-yaml.yaml
│   ├── 003-yaml.yaml
│   ├── 004-yaml.yaml
│   ├── 005-markdown.md
│   ├── 006-bash.sh
│   ├── 007-markdown.md
│   ├── 008-yaml.yaml
├── 04-infrastruttura/
│   ├── 001-yaml.yaml
│   ├── 002-bash.sh
│   ├── 003-bash.sh
│   ├── 004-bash.sh
│   ├── 005-bash.sh
│   ├── 006-bash.sh
│   ├── 007-bash.sh
│   ├── 008-snippet.txt
│   ├── 009-bash.sh
│   ├── 010-bash.sh
│   ├── 011-bash.sh
│   ├── 012-bash.sh
│   ├── 013-ini.ini
│   ├── 014-bash.sh
│   ├── 015-bash.sh
├── 05-canali/
│   ├── 001-bash.sh
│   ├── 002-bash.sh
│   ├── 003-snippet.txt
│   ├── 004-snippet.txt
│   ├── 005-bash.sh
│   ├── 006-markdown.md
│   ├── 007-bash.sh
│   ├── 008-bash.sh
│   ├── 009-markdown.md
│   ├── 010-markdown.md
│   ├── 011-markdown.md
│   ├── 012-yaml.yaml
│   ├── 013-bash.sh
├── 06-memoria/
│   ├── 001-snippet.txt
│   ├── 002-snippet.txt
│   ├── 003-snippet.txt
│   ├── 004-yaml.yaml
│   ├── 005-snippet.txt
├── 07-skills/
│   ├── 001-bash.sh
│   ├── 002-bash.sh
│   ├── 003-snippet.txt
│   ├── 004-snippet.txt
│   ├── 005-yaml.yaml
│   ├── 006-snippet.txt
│   ├── 007-bash.sh
├── 08-mcp/
│   ├── 001-json.json
│   ├── 002-json.json
│   ├── 003-json.json
│   ├── 004-bash.sh
│   ├── 005-bash.sh
│   ├── 006-yaml.yaml
│   ├── 007-json.json
│   ├── 008-json.json
│   ├── 009-json.json
│   ├── 010-json.json
│   ├── 011-typescript.ts
│   ├── 012-yaml.yaml
│   ├── 013-json.json
│   ├── 014-json.json
├── 09-workflow/
│   ├── 001-snippet.txt
│   ├── 002-snippet.txt
│   ├── 003-snippet.txt
│   ├── 004-snippet.txt
│   ├── 005-yaml.yaml
│   ├── 006-bash.sh
│   ├── 007-bash.sh
│   ├── 008-bash.sh
│   ├── 009-snippet.txt
│   ├── 010-bash.sh
│   ├── 011-bash.sh
│   ├── 012-bash.sh
│   ├── 013-snippet.txt
├── 10-sicurezza/
│   ├── 001-snippet.txt
│   ├── 002-snippet.txt
│   ├── 003-snippet.txt
│   ├── 004-yaml.yaml
│   ├── 005-yaml.yaml
│   ├── 006-bash.sh
│   ├── 007-yaml.yaml
│   ├── 008-yaml.yaml
│   ├── 009-yaml.yaml
│   ├── 010-yaml.yaml
│   ├── 011-bash.sh
│   ├── 012-yaml.yaml
├── 11-template/
│   ├── 001-bash.sh
│   ├── 002-snippet.txt
│   ├── 003-snippet.txt
│   ├── 004-yaml.yaml
│   ├── 005-snippet.txt
│   ├── 006-snippet.txt
│   ├── 007-snippet.txt
│   ├── 008-yaml.yaml
│   ├── 009-snippet.txt
│   ├── 010-snippet.txt
│   ├── 011-snippet.txt
│   ├── 012-yaml.yaml
│   ├── 013-snippet.txt
│   ├── 014-snippet.txt
│   ├── 015-yaml.yaml
├── 12-esercizi/
│   ├── 001-snippet.txt
│   ├── 002-snippet.txt
│   ├── 003-bash.sh
│   ├── 004-snippet.txt
├── 14-commercializzazione/
│   ├── 001-snippet.txt
│   ├── 002-snippet.txt
├── 15-faq/
│   ├── 001-bash.sh
├── 16-troubleshooting/
│   ├── 001-bash.sh
│   ├── 002-bash.sh
│   ├── 003-bash.sh
│   ├── 004-bash.sh
│   ├── 005-bash.sh
│   ├── 006-bash.sh
│   ├── 007-bash.sh
│   ├── 008-bash.sh
│   ├── 009-bash.sh
│   ├── 010-bash.sh
│   ├── 011-bash.sh
│   ├── 012-snippet.txt
│   ├── 013-snippet.txt
├── appendici/
│   ├── 001-snippet.txt
│   ├── 002-yaml.yaml
│   ├── 003-markdown.md
│   ├── 004-markdown.md
```

## Convenzione nomi

`NNN-lingua.ext` dove:
- **NNN** = numero progressivo nel capitolo (001, 002, ...)
- **lingua** = linguaggio del blocco (bash, yaml, json, markdown, snippet...)
- **ext** = estensione corrispondente (.sh, .yaml, .json, .md, .txt...)

## Come usare gli esempi

1. Naviga nella cartella del capitolo che ti interessa
2. Apri il file — il contenuto è lo stesso blocco di codice che trovi nel libro
3. Copia e adatta al tuo ambiente (sostituisci token, percorsi, nomi dominio)

> **Nota:** i file `snippet.txt` contengono output di esempio o pseudo-codice illustrativo — non sono pensati per essere eseguiti direttamente.

## Riferimenti

- **Libro:** [agenticlawitalia.it](https://agenticlawitalia.it)
- **Repository:** [github.com/agenticlawitalia/guidaopenclaw](https://github.com/agenticlawitalia/guidaopenclaw)
- **Licenza:** Creative Commons BY-SA 4.0

---
*Generato da `extract-code.ps1`*