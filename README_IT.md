# Hotel Booking Management System

* 🇬🇧 [English Version](README.md)
* 🇩🇪 [Deutsche Version](README_DE.md)

## 📁 Struttura del Progetto

```
hotel-booking-system/
│
├── resources/
│   └── database.sql          # Script SQL per la creazione del database
│
├── README_IT.md      # Questo file
├── README_DE.md
├── README.md
│
└── Hotel-Booking-System.jar  # File eseguibile dell'applicazione
```

---

## 🛠️ Istruzioni di Installazione

### Prerequisiti
- **Java Runtime Environment (JRE)**: Java 17 o superiore
- **Database**: MySQL 8.0+ o PostgreSQL 12+
- **Accesso amministrativo**: Per configurare il database

### Passaggi di Installazione

#### 1️⃣ **Creazione del Database**
Eseguire lo script SQL che si trova nel file `database.sql`:

- **Per MySQL:**
  ```bash
  mysql -u root -p < database.sql
  ```

- **Per PostgreSQL:**
  ```bash
  psql -U postgres -f database.sql
  ```

**Nota:** Lo script crea automaticamente il database e include alcuni dati di esempio per testare l'applicazione.

#### 2️⃣ **Esecuzione dell'Applicazione**
Lanciare il file `.jar`:
```bash
java -jar Hotel-Booking-System.jar
```

#### 3️⃣ **Configurazione del Database**
Alla prima apertura dell'applicazione:

1. Nella finestra di configurazione, inserire i seguenti dati:
   - **Host del Database**: (es. `localhost`, `127.0.0.1`)
   - **Porta**: (di default `3306` per MySQL, `5432` per PostgreSQL)
   - **Nome Database**: `hotel_booking_system`
   - **Username**: (es. `root` per MySQL, `postgres` per PostgreSQL)
   - **Password**: Lasciare vuoto se non presente

2. Cliccare su **"Connetti"** per completare la configurazione

---

## 📖 Descrizione dell'Applicazione

Il **Sistema di Gestione Prenotazioni Alberghiere** è un'applicazione desktop completa progettata per gestire tutti gli aspetti delle operazioni alberghiere. Sviluppata con Java Swing, offre un'interfaccia intuitiva per la gestione di prenotazioni, camere, ospiti, contabilità, revenue management e attività amministrative.

### Caratteristiche Principali:
- **Sistema multi-utente** con controllo degli accessi basato sui ruoli
- **Gestione completa del ciclo di vita delle prenotazioni** (dalla prenotazione al checkout)
- **Prezzi dinamici** con strumenti di revenue management
- **Modulo contabilità** con fatturazione e tracciamento pagamenti
- **Chiusure giornaliere automatiche** a mezzanotte
- **Supporto multilingua** (Inglese, Tedesco, Italiano)
- **Reportistica completa** con molteplici formati di esportazione
- **Gestione ospiti corporate** con sconti automatici
- **Sistema carte fedeltà** con benefici graduali
- **Gestione housekeeping** per il tracciamento dello stato delle camere

L'applicazione è progettata per hotel di tutte le dimensioni e supporta molteplici ruoli utente tra cui Amministratore, Manager, Receptionist, Contabilità, Revenue Manager e Personale Housekeeping.

---

## 📊 Funzioni dell'Applicazione - Guida Utente per Pannello

### 🔐 **Pannello Login**
Il punto di accesso all'applicazione con autenticazione sicura.

**Funzioni:**
- ✅ Login sicuro con username e password
- ✅ Crittografia password (hashing BCrypt)
- ✅ Selezione lingua (Inglese, Tedesco, Italiano)
- ✅ Finestra di configurazione database
- ✅ Memorizzazione impostazioni database
- ✅ Validazione connessione
- ✅ Gestione errori con messaggi user-friendly
- ✅ Riconnessione automatica in caso di perdita connessione

**Come Usarlo:**
1. Selezionare la lingua preferita dal menu a tendina
2. Inserire username e password
3. Cliccare su "Login"
4. Al primo utilizzo, configurare la connessione al database tramite il pulsante impostazioni

---

### 🏠 **Pannello Dashboard**
Panoramica centrale delle operazioni alberghiere quotidiane e metriche chiave.

**Funzioni:**
- ✅ Visualizzazione statistiche in tempo reale
- ✅ Lista check-in di oggi con nomi ospiti e orari
- ✅ Lista check-out di oggi con numeri camera e orari
- ✅ Accesso rapido alle prenotazioni (doppio click per visualizzare dettagli)
- ✅ Panoramica stato camere (Pulita, Sporca, Manutenzione, Fuori Servizio)
- ✅ Numero di arrivi e partenze di oggi
- ✅ Capacità di auto-aggiornamento
- ✅ Visualizzazione data corrente
- ✅ Indicatori di stato con codici colore

**Come Usarlo:**
1. Visualizzare i check-in di oggi nella tabella superiore
2. Visualizzare i check-out di oggi nella tabella inferiore
3. Fare doppio click su una prenotazione per visualizzare i dettagli completi
4. Monitorare lo stato delle camere nel pannello destro
5. La dashboard si aggiorna automaticamente quando le prenotazioni vengono modificate

---

### 📅 **Pannello Prenotazioni**
Gestione completa delle prenotazioni dalla creazione al checkout.

**Funzioni:**
- ✅ Creazione nuove prenotazioni con selezione ospite e camera
- ✅ Visualizzazione di tutte le prenotazioni in una tabella ordinabile
- ✅ Modifica prenotazioni esistenti (date, camera, ospiti)
- ✅ Eliminazione prenotazioni con conferma
- ✅ Check-in ospiti (cambia stato in "Ospite Presente")
- ✅ Check-out ospiti (cambia stato in "Ospite Partito")
- ✅ Annullamento prenotazioni (cambia stato in "Annullata")
- ✅ Funzionalità di ricerca e filtro in tempo reale
- ✅ Gestione stati prenotazione (In Attesa, Confermata, Ospite Presente, Ospite Partito, Annullata)
- ✅ Calcolo automatico prezzo includendo:
  - Prezzo base camera
  - Supplementi adulti aggiuntivi
  - Supplementi bambini aggiuntivi
  - Costi colazione
  - Sconti corporate
  - Sconti carta fedeltà
- ✅ Tracciamento storico prenotazioni
- ✅ Visualizzazione informazioni ospite
- ✅ Validazione disponibilità camere
- ✅ Prevenzione prenotazioni sovrapposte
- ✅ Supporto ospiti multipli per prenotazione
- ✅ Opzione colazione per ospite

**Come Usarlo:**
1. Cliccare "Aggiungi Prenotazione" per creare una nuova prenotazione
2. Selezionare l'ospite dal menu a tendina o crearne uno nuovo
3. Scegliere camera e date
4. Selezionare numero di adulti e bambini
5. Aggiungere opzioni colazione se necessario
6. Il sistema calcola automaticamente il prezzo totale
7. Salvare la prenotazione
8. Usare il campo ricerca per trovare prenotazioni specifiche
9. Fare doppio click su una prenotazione per visualizzare/modificare i dettagli
10. Click destro per azioni rapide (Check-in, Check-out, Annulla)

---

### 🛏️ **Pannello Camere**
Gestione camere hotel, tipi camera e stato camere.

**Funzioni:**
- ✅ Visualizzazione di tutte le camere con stato corrente
- ✅ Aggiunta nuove camere con piano e numero
- ✅ Modifica dettagli camera (tipo, capacità, stato)
- ✅ Eliminazione camere (con validazione)
- ✅ Cambio stato camera (Pulita, Sporca, Manutenzione, Fuori Servizio)
- ✅ Definizione tipi camera (Singola, Doppia, Suite, Familiare, Matrimoniale)
- ✅ Impostazione massimo adulti e bambini per camera
- ✅ Impostazione limite età bambini per tipo camera
- ✅ Configurazione prezzo base per tipo camera
- ✅ Descrizioni e note camere
- ✅ Organizzazione per piano
- ✅ Visualizzazione disponibilità camere
- ✅ Pianificazione manutenzione
- ✅ Pulsanti rapidi aggiornamento stato

**Come Usarlo:**
1. Visualizzare tutte le camere nella tabella principale
2. Cliccare "Aggiungi Camera" per creare una nuova camera
3. Inserire numero camera, piano e selezionare tipo camera
4. Impostare capacità massima (adulti e bambini)
5. Impostare stato iniziale
6. Modificare camere selezionandole e cliccando "Modifica"
7. Cambiare stato camera per coordinamento housekeeping
8. Filtrare per stato o tipo camera
9. Usare tab "Tipi Camera" per gestire categorie camere e prezzi

---

### 👥 **Pannello Ospiti**
Gestione completa profili ospiti e tracciamento storico.

**Funzioni:**
- ✅ Creazione nuovi profili ospite
- ✅ Modifica informazioni ospite
- ✅ Eliminazione record ospiti (con validazione)
- ✅ Memorizzazione dettagli contatto ospiti (email, telefono)
- ✅ Salvataggio indirizzi ospiti (via, città, CAP, paese)
- ✅ Gestione carte fedeltà con numero carta
- ✅ Livelli carta fedeltà (Base, Silver, Gold, Platinum, Exclusive)
- ✅ Calcolo automatico sconto basato su livello fedeltà
- ✅ Associazione ospiti corporate
- ✅ Visualizzazione storico prenotazioni ospite
- ✅ Ricerca ospiti per nome, email o numero carta
- ✅ Esportazione lista ospiti in Excel/CSV
- ✅ Statistiche ospite (prenotazioni totali, spesa totale)
- ✅ Marcatura ospiti VIP

**Come Usarlo:**
1. Cliccare "Aggiungi Ospite" per creare un nuovo profilo
2. Inserire nome, cognome e dettagli contatto ospite
3. Aggiungere informazioni indirizzo
4. Assegnare tipo carta fedeltà se applicabile
5. Collegare all'azienda per ospiti corporate
6. Visualizzare storico prenotazioni ospite selezionando l'ospite e cliccando "Storico"
7. Cercare ospiti usando il campo ricerca
8. Modificare dettagli ospite secondo necessità
9. Il sistema applica automaticamente sconti fedeltà su nuove prenotazioni

**Benefici Carta Fedeltà:**
- **Base**: 0% sconto (predefinito)
- **Silver**: 5% sconto su tariffe camera
- **Gold**: 10% sconto su tariffe camera
- **Platinum**: 15% sconto su tariffe camera
- **Exclusive**: 20% sconto su tariffe camera

---

### 🏢 **Pannello Aziende**
Gestione clienti corporate e account business.

**Funzioni:**
- ✅ Creazione profili azienda
- ✅ Modifica informazioni azienda
- ✅ Eliminazione aziende (con validazione)
- ✅ Memorizzazione indirizzi legali
- ✅ Memorizzazione indirizzi fatturazione (possono differire da legale)
- ✅ Registrazione partita IVA
- ✅ Configurazione aliquota IVA specifica azienda
- ✅ Impostazioni percentuale sconto aziendale
- ✅ Associazione ospiti con aziende
- ✅ Visualizzazione storico prenotazioni azienda
- ✅ Statistiche e report azienda
- ✅ Generazione automatica fatture con dettagli azienda
- ✅ Prezzi in blocco per accordi corporate

**Come Usarlo:**
1. Cliccare "Aggiungi Azienda" per creare nuovo cliente corporate
2. Inserire nome azienda e informazioni fiscali (Partita IVA)
3. Impostare indirizzo legale
4. Impostare indirizzo fatturazione (se diverso)
5. Configurare aliquota IVA (es. 20%, 22%)
6. Impostare percentuale sconto aziendale (es. 15% sconto)
7. Collegare ospiti all'azienda
8. Tutte le prenotazioni da ospiti azienda ricevono automaticamente lo sconto corporate
9. Le fatture includono dettagli azienda e calcoli IVA

---

### 💰 **Pannello Contabilità**
Gestione finanziaria completa con schede multiple.

**Funzioni Principali:**
- ✅ Interfaccia multi-scheda (Fatture, Pagamenti, Chiusure Giornaliere, Riepilogo)
- ✅ Automazione chiusura giornaliera
- ✅ Opzione chiusura giornaliera manuale
- ✅ Dashboard riepilogo finanziario
- ✅ Filtro per intervallo date
- ✅ Capacità di esportazione
- ✅ Calcoli saldo in tempo reale

#### **Scheda Fatture:**
- ✅ Visualizzazione tutte le fatture in ordine cronologico
- ✅ Filtro fatture per intervallo date
- ✅ Gestione stato fatture (Emessa, Pagata, Annullata)
- ✅ Visualizzazione dettagli fattura con voci
- ✅ Generazione automatica fatture da prenotazioni
- ✅ Auto-incremento numero fattura
- ✅ Calcolo e visualizzazione IVA
- ✅ Gestione fatture azienda
- ✅ Gestione fatture ospiti
- ✅ Modifica stato fattura
- ✅ Esportazione singola fattura in PDF
- ✅ Stampa fatture
- ✅ Funzionalità ricerca fatture

#### **Scheda Pagamenti:**
- ✅ Registrazione nuovi pagamenti
- ✅ Visualizzazione storico tutti i pagamenti
- ✅ Molteplici metodi pagamento (Contanti, Carta di Credito, Bonifico, Assegno)
- ✅ Supporto pagamenti parziali
- ✅ Elaborazione rimborsi
- ✅ Collegamento pagamenti a fatture
- ✅ Conferma pagamento
- ✅ Tracciamento data pagamento
- ✅ Calcolo saldo da pagare
- ✅ Note e riferimenti pagamento

#### **Scheda Chiusure Giornaliere:**
- ✅ Visualizzazione tutte le chiusure giornaliere passate
- ✅ Chiusura automatica a mezzanotte
- ✅ Attivazione chiusura manuale
- ✅ Riepilogo entrate giornaliere
- ✅ Suddivisione pagamenti contanti e carta
- ✅ Numero di check-in e check-out
- ✅ Riepilogo prenotazioni del giorno
- ✅ Tracciamento fatture in sospeso
- ✅ Conferma chiusura
- ✅ Visualizzazione report chiusure dettagliati

#### **Scheda Riepilogo:**
- ✅ Visualizzazione entrate totali (mese corrente)
- ✅ Pagamenti totali ricevuti
- ✅ Saldo in sospeso (fatture non pagate)
- ✅ Statistiche da inizio mese
- ✅ Statistiche da inizio anno
- ✅ Indicatori visivi (verde/rosso per profitto/perdita)
- ✅ Panoramica rapida salute finanziaria

**Come Usarlo:**
1. **Per Fatture**: 
   - Selezionare intervallo date per visualizzare fatture
   - Fare doppio click per visualizzare dettagli
   - Usare "Cambia Stato" per segnare come pagata
   - Esportare singole fatture tramite "Esporta PDF"

2. **Per Pagamenti**:
   - Cliccare "Aggiungi Pagamento" per registrare nuovo pagamento
   - Selezionare fattura associata
   - Scegliere metodo pagamento
   - Inserire importo (può essere parziale)
   - Aggiungere note se necessario
   - Il sistema aggiorna il saldo fattura automaticamente

3. **Per Chiusura Giornaliera**:
   - Rivedere chiusure automatiche ogni mattina
   - Cliccare "Esegui Chiusura" per chiusura manuale
   - Visualizzare suddivisione dettagliata attività del giorno
   - Esportare report chiusura se necessario

4. **Per Riepilogo**:
   - Monitorare salute finanziaria a colpo d'occhio
   - Verificare saldi in sospeso
   - Rivedere totali mensili/annuali
   - Usare per decisioni finanziarie rapide

---

### 📝 **Pannello Fatture** (Autonomo)
Gestione fatture dedicata con funzionalità avanzate.

**Funzioni:**
- ✅ Emissione nuove fatture manualmente
- ✅ Creazione automatica fatture da prenotazioni
- ✅ Numerazione progressiva fatture
- ✅ Gestione righe dettaglio fattura
- ✅ Voci multiple per fattura
- ✅ Controllo quantità e prezzo unitario
- ✅ Calcolo totale automatico
- ✅ Calcolo IVA per voce
- ✅ Personalizzazione intestazione fattura
- ✅ Informazioni cliente su fattura
- ✅ Integrazione logo aziendale
- ✅ Template fatture
- ✅ Esportazione PDF con formattazione professionale
- ✅ Capacità invio fattura via email
- ✅ Archivio fatture

**Come Usarlo:**
1. Selezionare prenotazione da fatturare
2. Il sistema genera la fattura automaticamente
3. Rivedere voci (costi camera, colazioni, extra)
4. Verificare calcoli IVA
5. Confermare ed emettere fattura
6. Stampare o inviare via email all'ospite
7. Visualizzare fatture storiche in qualsiasi momento

---

### 💳 **Pannello Pagamenti** (Autonomo)
Tracciamento ed elaborazione pagamenti dedicati.

**Funzioni:**
- ✅ Registrazione pagamenti singoli
- ✅ Registrazione pagamenti multipli per una fattura
- ✅ Suddivisione pagamenti tra metodi di pagamento
- ✅ Gestione rimborsi
- ✅ Tracciamento metodo pagamento (Contanti, Carta, Bonifico, Assegno)
- ✅ Ricevute conferma pagamento
- ✅ Memorizzazione ID/riferimento transazione
- ✅ Registrazione data e ora pagamento
- ✅ Aggiornamento saldo automatico
- ✅ Storico pagamenti per fattura
- ✅ Capacità storno pagamento
- ✅ Note pagamento

**Come Usarlo:**
1. Cliccare "Aggiungi Pagamento"
2. Selezionare fattura da pagare
3. Inserire importo pagamento
4. Scegliere metodo pagamento
5. Aggiungere riferimento transazione se applicabile
6. Confermare pagamento
7. Il sistema aggiorna lo stato fattura automaticamente
8. Stampare ricevuta pagamento se necessario

---

### 📊 **Pannello Report**
Capacità di reportistica avanzata ed esportazione.

**Funzioni:**
- ✅ Molteplici tipi di report:
  - Report Fatture
  - Report Pagamenti
  - Report Prenotazioni
  - Riepilogo Mensile
  - Report Occupazione
  - Report Entrate
- ✅ Selezione intervallo date
- ✅ Anteprima report prima dell'esportazione
- ✅ Formati esportazione:
  - PDF (documenti formattati)
  - Excel (XLSX con formule)
  - CSV (esportazione dati)
  - JSON (integrazione API)
  - XML (integrazione sistema)
- ✅ Stampa diretta da anteprima
- ✅ Filtri report personalizzati
- ✅ Generazione report programmata
- ✅ Template report
- ✅ Visualizzazione statistiche
- ✅ Analisi comparativa (periodo su periodo)

**Come Usarlo:**
1. Selezionare tipo report dal menu a tendina
2. Impostare intervallo date usando selettori data
3. Cliccare "Genera Anteprima" per visualizzare report
4. Rivedere dati nel pannello anteprima
5. Selezionare formato esportazione
6. Cliccare "Esporta" per salvare file
7. Scegliere posizione salvataggio
8. Aprire file esportato con applicazione appropriata

**Spiegazione Tipi Report:**
- **Report Fatture**: Tutte le fatture per periodo con totali e IVA
- **Report Pagamenti**: Tutti i pagamenti ricevuti con suddivisione metodi
- **Report Prenotazioni**: Tutte le prenotazioni con stato ed entrate
- **Riepilogo Mensile**: Panoramica finanziaria completa del mese
- **Report Occupazione**: Tassi occupazione camere e disponibilità
- **Report Entrate**: Analisi entrate per tipo camera e data

---

### 💰 **Pannello Revenue**
Strumenti di pricing dinamico e revenue management.

**Funzioni:**
- ✅ Vista calendario mensile dei prezzi
- ✅ Gestione prezzi per tipo camera
- ✅ Personalizzazione prezzi giornalieri
- ✅ Aggiornamenti prezzi in blocco per intervalli date
- ✅ Strategie pricing stagionali
- ✅ Pricing weekend vs giorni feriali
- ✅ Supplementi persone aggiuntive:
  - Pricing adulti aggiuntivi
  - Pricing bambini aggiuntivi
  - Configurazione limite età bambini
- ✅ Pricing colazione
- ✅ Creazione e gestione regole prezzo
- ✅ Aggiustamenti tariffa dinamici
- ✅ Pricing basato su occupazione
- ✅ Tracciamento storico prezzi
- ✅ Previsione entrate
- ✅ Calendario prezzi visivo

**Come Usarlo:**
1. Selezionare mese usando frecce navigazione
2. Scegliere tipo camera dal menu a tendina
3. Visualizzare prezzi correnti nella griglia calendario
4. Cliccare su una data per modificare il prezzo di quel giorno
5. Usare "Applica in Blocco" per impostare prezzi per più giorni:
   - Selezionare data inizio
   - Selezionare data fine
   - Inserire prezzo
   - Applicare a tutti i giorni nell'intervallo
6. Impostare supplementi:
   - Prezzo per notte adulto aggiuntivo
   - Prezzo per notte bambino aggiuntivo
   - Prezzo colazione per persona
7. Rivedere modifiche prezzi nel calendario
8. Il sistema usa automaticamente questi prezzi per nuove prenotazioni

**Strategie Pricing:**
- Impostare prezzi più alti per weekend e festività
- Prezzi più bassi per giorni feriali per aumentare occupazione
- Aggiustamenti stagionali (tariffe estive/invernali)
- Pricing eventi speciali
- Sconti prenotazione anticipata
- Offerte last-minute

---

### 🧹 **Pannello Housekeeping**
Gestione stato camere e coordinamento pulizie.

**Funzioni:**
- ✅ Panoramica stato camere in tempo reale
- ✅ Registro pulizie camere
- ✅ Cambio stato camera:
  - Pulita → Pronta per ospite
  - Sporca → Necessita pulizia
  - Manutenzione → In riparazione
  - Soggiorno → Ospite attualmente in camera
  - Partenza → Giorno checkout
  - Fuori Servizio → Camera non disponibile
- ✅ Lista pulizie prioritarie
- ✅ Assegnazione compiti pulizia
- ✅ Tracciamento completamento pulizie
- ✅ Tracciamento tempo per compiti pulizia
- ✅ Metriche performance housekeeping
- ✅ Note ispezione camere
- ✅ Creazione richieste manutenzione
- ✅ Vista piano per piano
- ✅ Pulsanti aggiornamento stato rapido

**Come Usarlo:**
1. Visualizzare tutte le camere con stato corrente
2. Vedere lista priorità (partenze prima, poi camere sporche)
3. Selezionare camera da aggiornare
4. Cliccare pulsante stato per cambiare:
   - "Segna Pulita" quando pulizia completata
   - "Segna Sporca" se necessita pulizia
   - "Manutenzione" se necessita riparazione
5. Aggiungere note sulla condizione camera
6. Visualizzare storico pulizie
7. Tracciare tempo speso per ogni camera
8. Generare report pulizie

**Workflow Stato Camera:**
- Ospite fa checkout → Stato: Partenza
- Housekeeping pulisce → Stato: Sporca → Pulita
- Camera pronta per nuovo ospite → Stato: Pulita
- Ospite fa check-in → Stato: Soggiorno
- Ospite fa checkout → Il ciclo si ripete

---

### ⚙️ **Pannello Admin**
Amministrazione sistema e configurazione.

**Funzioni:**

#### **Scheda Gestione Utenti:**
- ✅ Creazione nuovi account utente
- ✅ Modifica dettagli utente
- ✅ Eliminazione utenti (con validazione)
- ✅ Gestione password (crittografia BCrypt)
- ✅ Assegnazione ruoli:
  - ADMIN (accesso completo)
  - MANAGER (accesso operazioni)
  - RECEPTIONIST (accesso prenotazioni e ospiti)
  - ACCOUNTING (accesso finanziario)
  - REVENUE (accesso pricing)
  - HOUSEKEEPER (accesso stato camere)
- ✅ Attivazione/disattivazione utente
- ✅ Log attività utente
- ✅ Tracciamento ultimo accesso
- ✅ Funzionalità reset password

#### **Scheda Tipi Camera:**
- ✅ Definizione categorie camere
- ✅ Impostazione prezzi base per tipo camera
- ✅ Descrizioni tipi camera
- ✅ Configurazione capacità
- ✅ Lista amenità per tipo
- ✅ Icone/immagini tipo camera
- ✅ Tipi camera attivi/inattivi

#### **Scheda Regole Prezzo:**
- ✅ Creazione regole pricing
- ✅ Gestione priorità regole
- ✅ Regole basate su date
- ✅ Regole basate su occupazione
- ✅ Regole stagionali
- ✅ Regole eventi speciali
- ✅ Regole soggiorno minimo
- ✅ Regole soggiorno massimo

#### **Scheda Servizi Esterni:**
- ✅ Configurazione integrazioni OTA:
  - Booking.com
  - Expedia
  - Airbnb
  - Altre piattaforme
- ✅ Gestione chiavi API
- ✅ Configurazione endpoint API
- ✅ Memorizzazione token (crittografati)
- ✅ Monitoraggio stato servizio
- ✅ Impostazioni sincronizzazione
- ✅ Tracciamento commissioni

#### **Scheda Impostazioni Hotel:**
- ✅ Configurazione nome hotel
- ✅ Indirizzo hotel
- ✅ Informazioni contatto
- ✅ Impostazioni tasse/IVA
- ✅ Valuta predefinita
- ✅ Orari di apertura
- ✅ Orari check-in/check-out
- ✅ Politiche cancellazione
- ✅ Requisiti deposito
- ✅ Dettagli bancari per fatture:
  - Nome banca
  - IBAN
  - BIC/SWIFT
- ✅ Upload logo
- ✅ Template email
- ✅ Preferenze sistema

**Come Usarlo:**

1. **Gestione Utenti**:
   - Cliccare "Aggiungi Utente" per creare account
   - Inserire username e password iniziale
   - Assegnare ruolo appropriato
   - L'utente può cambiare password al primo accesso
   - Disattivare utenti invece di eliminarli per traccia controllo

2. **Tipi Camera**:
   - Definire tutte le categorie camere offerte dall'hotel
   - Impostare prezzi base (possono essere sovrascritti nel pannello Revenue)
   - Descrivere amenità e caratteristiche
   - Usato in tutto il sistema per categorizzazione camere

3. **Regole Prezzo**:
   - Creare regole per pricing automatico
   - Le regole si applicano automaticamente in base alle condizioni
   - Regole priorità superiore sovrascrivono priorità inferiore
   - Utile per strategie pricing complesse

4. **Servizi Esterni**:
   - Aggiungere credenziali API per ogni OTA
   - Testare connessione per assicurare configurazione corretta
   - Monitorare stato sincronizzazione
   - Tracciare commissioni per piattaforma

5. **Impostazioni Hotel**:
   - Completare tutti i campi per fatture professionali
   - Impostare predefiniti a livello sistema
   - Caricare logo per branding
   - Configurare regole business

---

## 🌐 Supporto Multilingua

L'applicazione supporta tre lingue con traduzione completa dell'interfaccia:

- 🇬🇧 **Inglese** - Traduzione completa interfaccia
- 🇩🇪 **Tedesco (Deutsch)** - Interfaccia tedesca completa
- 🇮🇹 **Italiano** - Interfaccia italiana completa

**Funzioni:**
- ✅ Selezione lingua al login
- ✅ Tutti i menu tradotti
- ✅ Tutti i dialoghi tradotti
- ✅ Tutti i messaggi tradotti
- ✅ Localizzazione formato date
- ✅ Localizzazione formato valuta
- ✅ Localizzazione formato numeri

---

## 🔒 Funzionalità di Sicurezza

- ✅ Crittografia password usando BCrypt
- ✅ Controllo accessi basato sui ruoli (RBAC)
- ✅ Gestione sessioni
- ✅ Traccia controllo per operazioni critiche
- ✅ Crittografia connessione database
- ✅ Validazione input per prevenire SQL injection
- ✅ Memorizzazione sicura chiavi API
- ✅ Registrazione attività utente
- ✅ Timeout sessione automatico
- ✅ Requisiti robustezza password

---

## 📋 Requisiti di Sistema

### Requisiti Minimi
- **Memoria (RAM)**: 2 GB
- **Spazio Disco**: 200 MB
- **Risoluzione Schermo**: 1024x768 (consigliato 1366x768 o superiore)
- **Connessione Internet**: Per sincronizzazione servizi esterni (opzionale)
- **Sistema Operativo**: Windows 7+, macOS 10.12+, Linux (con supporto Java)

### Requisiti Consigliati
- **Memoria (RAM)**: 4 GB o superiore
- **Spazio Disco**: 500 MB
- **Risoluzione Schermo**: 1920x1080
- **Connessione Internet**: Banda larga per backup cloud
- **Sistema Operativo**: Windows 10+, macOS 12+, Ubuntu 20.04+

---

## 👥 Ruoli Utente e Permessi

### **ADMIN**
Accesso completo sistema, incluso:
- Tutti i pannelli e funzionalità
- Gestione utenti
- Configurazione sistema
- Gestione database
- Impostazioni sicurezza

### **MANAGER**
Accesso gestione operativa:
- Dashboard
- Prenotazioni (creare, modificare, check-in, check-out)
- Camere (visualizzare, modificare, stato)
- Ospiti (gestione completa)
- Aziende (gestione completa)
- Contabilità (visualizzare, creare fatture/pagamenti)
- Revenue (controllo pricing completo)
- Report (tutti i report)

### **RECEPTIONIST**
Operazioni front desk:
- Dashboard
- Prenotazioni (creare, modificare, check-in, check-out)
- Ospiti (creare, modificare, visualizzare)
- Aziende (visualizzare, collegare ospiti)
- Report base

### **ACCOUNTING**
Operazioni finanziarie:
- Dashboard (solo visualizzazione)
- Contabilità (accesso completo)
- Fatture (gestione completa)
- Pagamenti (gestione completa)
- Report (report finanziari)
- Chiusure giornaliere

### **REVENUE**
Gestione pricing:
- Dashboard (solo visualizzazione)
- Prenotazioni (solo visualizzazione)
- Revenue (controllo pricing completo)
- Regole prezzo
- Report (report entrate)

### **HOUSEKEEPER**
Gestione camere:
- Pannello housekeeping (accesso completo)
- Aggiornamenti stato camera
- Registri pulizie
- Richieste manutenzione

---

## 🔒 Credenziali Login Predefinite

Dopo aver eseguito lo script SQL, è possibile accedere con:
- **Username**: `admin`
- **Password**: `admin123`

 oppure
- **Username**: `manager`
- **Password**: `manager1`


⚠️ **IMPORTANTE**: Cambiare la password immediatamente dopo il primo accesso per motivi di sicurezza!

**Per Cambiare Password:**
1. Accedere come admin
2. Andare al Pannello Admin
3. Selezionare scheda Utenti
4. Modificare il proprio account utente
5. Inserire nuova password
6. Salvare modifiche

---

## ❓ Domande Frequenti

**D: Il database non si connette?**
R: Verificare che il servizio MySQL/PostgreSQL sia in esecuzione e che le credenziali siano corrette. Verificare che il nome database sia `hotel_booking_system`.

**D: Quale versione Java devo usare?**
R: Java 17 o superiore (consigliato Java 21 per le migliori prestazioni).

**D: Dove vengono salvati i file?**
R: Tutti i dati vengono salvati nel database configurato. Nessun file locale eccetto configurazione.

**D: Posso modificare i dati predefiniti?**
R: Sì, attraverso il pannello Admin dopo il login. È possibile aggiungere/modificare/eliminare tutti i dati master.

**D: Come creo un backup?**
R: Usare gli strumenti di backup nativi del database (mysqldump per MySQL, pg_dump per PostgreSQL).

**D: Possono accedere più utenti simultaneamente?**
R: Sì, il sistema supporta utenti concorrenti che accedono allo stesso database.

**D: Come aggiungo nuovi tipi camera?**
R: Pannello Admin → scheda Tipi Camera → Aggiungi Tipo Camera

**D: Cosa succede se dimentico la password admin?**
R: Connettersi direttamente al database e aggiornare la tabella utente, oppure eseguire nuovamente lo script database (resetterà tutti i dati).

**D: Posso personalizzare i template fatture?**
R: Attualmente, il formato fattura è standard. La personalizzazione richiede modifica del codice.

**D: Come vengono calcolati i prezzi?**
R: Prezzo base camera + (adulti aggiuntivi × tariffa adulti) + (bambini aggiuntivi × tariffa bambini) + (conteggio colazioni × tariffa colazione) - sconti (fedeltà + corporate)

**D: Cosa succede a mezzanotte?**
R: Viene eseguita la chiusura giornaliera automatica, calcolando il riepilogo finanziario del giorno.

**D: Posso esportare i report?**
R: Sì, in formati PDF, Excel, CSV, JSON e XML tramite il Pannello Report.

---

## 🛠️ Supporto Tecnico

### Problemi Comuni e Soluzioni

**Problema: L'applicazione non si avvia**
- Soluzione: Verificare che Java sia installato: `java -version`
- Assicurarsi di eseguire Java 17+

**Problema: Errore connessione database**
- Soluzione: Verificare che il servizio database sia in esecuzione
- Verificare credenziali in configurazione
- Testare connessione database manualmente

**Problema: Prestazioni lente**
- Soluzione: Verificare indici database
- Aumentare memoria JVM: `java -Xmx2G -jar Hotel-Booking-System.jar`
- Rivedere dimensione database e pulire dati vecchi

**Problema: Login fallisce**
- Soluzione: Verificare username e password
- Verificare che l'utente sia attivo nel database
- Resettare password tramite database se necessario

**Problema: I prezzi non vengono calcolati correttamente**
- Soluzione: Verificare impostazioni pannello revenue
- Verificare che le regole prezzo siano attive
- Rivedere dettagli prenotazione per date corrette

---

## 📚 Risorse Aggiuntive

### Scorciatoie da Tastiera
- **Ctrl+N**: Nuova prenotazione (nel pannello Prenotazioni)
- **Ctrl+F**: Focus campo ricerca
- **Ctrl+R**: Aggiorna pannello corrente
- **Ctrl+P**: Stampa (nei report)
- **Ctrl+S**: Salva (nei dialoghi modifica)
- **Ctrl+Q**: Logout
- **F5**: Aggiorna dashboard

### Best Practices
1. **Routine Giornaliera**:
   - Controllare dashboard per arrivi/partenze di oggi
   - Eseguire check-in e check-out prontamente
   - Aggiornare stato camera man mano che le camere vengono pulite
   - Rivedere chiusura giornaliera ogni mattina

2. **Compiti Settimanali**:
   - Rivedere fatture in sospeso
   - Generare report entrate settimanali
   - Verificare stato manutenzione camere
   - Aggiornare pricing per periodi imminenti

3. **Compiti Mensili**:
   - Generare report finanziari mensili
   - Rivedere e aggiustare regole prezzo
   - Analizzare tassi occupazione
   - Backup database
   - Rivedere accessi utente e ruoli

4. **Gestione Dati**:
   - Backup database regolari (consigliato giornaliero)
   - Archiviare prenotazioni vecchie (annualmente)
   - Pulire prenotazioni annullate (mensile)
   - Aggiornare informazioni ospiti secondo necessità

---

## Informazioni Sistema

**Versione Software**: 1.0
**Data Rilascio**: Gennaio 2026
**Ultimo Aggiornamento**: 18 Gennaio 2026
**Versione Database**: 1.0
**Java Supportato**: 17, 21
**Build**: Produzione

---
## Documentazione
per la documentazione dettagliata visita il [sito](https://giovyangy.github.io/Hotel-Booking-System/index.html).

---
## 📞 Contatti
Sviluppatore Giovanni Angileri

Per segnalazioni di bug, assistenza, codice sorgente, [contattami qui](https://giovyangy.github.io/Lebenlauf/index.html#kontakt)
---

**© 2026 Hotel Booking Management System. Tutti i diritti riservati.**
