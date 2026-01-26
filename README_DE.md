# Hotel Buchungsverwaltungssystem

* 🇮🇹 [Versione Italiana](README_IT.md)
* 🇬🇧 [English Version](README.md)

## 📁 Projektstruktur

```
hotel-booking-system/
│
├── resources/
│   └── database.sql          # SQL-Skript zur Datenbankerstellung
│
├── README_IT.md
├── README_DE.md              # Diese Datei
├── README.md
│
└── Hotel-Booking-System.jar  # Ausführbare Anwendungsdatei
```

---

## 🛠️ Installationsanleitung

### Voraussetzungen
- **Java Runtime Environment (JRE)**: Java 17 oder höher
- **Datenbank**: MySQL 8.0+ oder PostgreSQL 12+
- **Administratorzugriff**: Zur Konfiguration der Datenbank

### Installationsschritte

#### 1️⃣ **Datenbankerstellung**
Führen Sie das SQL-Skript aus der Datei `database.sql` aus:

- **Für MySQL:**
  ```bash
  mysql -u root -p < database.sql
  ```

- **Für PostgreSQL:**
  ```bash
  psql -U postgres -f database.sql
  ```

**Hinweis:** Das Skript erstellt automatisch die Datenbank und enthält Beispieldaten zum Testen der Anwendung.

#### 2️⃣ **Anwendung ausführen**
Starten Sie die `.jar`-Datei:
```bash
java -jar Hotel-Booking-System.jar
```

#### 3️⃣ **Datenbankkonfiguration**
Beim ersten Start der Anwendung:

1. Geben Sie im Konfigurationsfenster folgende Daten ein:
   - **Datenbank-Host**: (z.B. `localhost`, `127.0.0.1`)
   - **Port**: (Standard `3306` für MySQL, `5432` für PostgreSQL)
   - **Datenbankname**: `hotel_booking_system`
   - **Benutzername**: (z.B. `root` für MySQL, `postgres` für PostgreSQL)
   - **Passwort**: Leer lassen, wenn kein Passwort gesetzt ist

2. Klicken Sie auf **"Verbinden"**, um die Konfiguration abzuschließen

---

## 📖 Anwendungsbeschreibung

Das **Hotel Buchungsverwaltungssystem** ist eine umfassende Desktop-Anwendung zur Verwaltung aller Aspekte des Hotelbetriebs. Mit Java Swing entwickelt, bietet es eine intuitive Benutzeroberfläche für die Verwaltung von Reservierungen, Zimmern, Gästen, Buchhaltung, Ertragsmanagement und administrativen Aufgaben.

### Hauptfunktionen:
- **Mehrbenutzersystem** mit rollenbasierter Zugriffskontrolle
- **Komplette Buchungslebenszyklusverwaltung** (von der Reservierung bis zum Checkout)
- **Dynamische Preisgestaltung** mit Revenue-Management-Tools
- **Buchhaltungsmodul** mit Rechnungsstellung und Zahlungsverfolgung
- **Automatische Tagesabschlüsse** um Mitternacht
- **Mehrsprachige Unterstützung** (Englisch, Deutsch, Italienisch)
- **Umfassende Berichterstattung** mit mehreren Exportformaten
- **Firmengästeverwaltung** mit automatischen Rabatten
- **Treuekartensystem** mit gestaffelten Vorteilen
- **Housekeeping-Verwaltung** zur Verfolgung des Zimmerstatus

Die Anwendung ist für Hotels jeder Größe konzipiert und unterstützt mehrere Benutzerrollen, darunter Administrator, Manager, Rezeptionist, Buchhaltung, Revenue Manager und Housekeeping-Personal.

---

## 📊 Anwendungsfunktionen - Benutzerhandbuch nach Bereichen

### 🔐 **Login-Bereich**
Der Einstiegspunkt zur Anwendung mit sicherer Authentifizierung.

**Funktionen:**
- ✅ Sichere Anmeldung mit Benutzername und Passwort
- ✅ Passwortverschlüsselung (BCrypt-Hashing)
- ✅ Sprachauswahl (Englisch, Deutsch, Italienisch)
- ✅ Datenbankkonfigurationsdialog
- ✅ Datenbankeinstellungen speichern
- ✅ Verbindungsvalidierung
- ✅ Fehlerbehandlung mit benutzerfreundlichen Meldungen
- ✅ Automatische Wiederverbindung bei Verbindungsverlust

**Verwendung:**
1. Wählen Sie Ihre bevorzugte Sprache aus dem Dropdown-Menü
2. Geben Sie Ihren Benutzernamen und Ihr Passwort ein
3. Klicken Sie auf "Anmelden"
4. Bei der ersten Verwendung konfigurieren Sie die Datenbankverbindung über die Einstellungsschaltfläche

---

### 🏠 **Dashboard-Bereich**
Zentrale Übersicht über tägliche Hotelbetriebe und Schlüsselkennzahlen.

**Funktionen:**
- ✅ Echtzeit-Statistikanzeige
- ✅ Liste der heutigen Check-ins mit Gästenamen und Zeiten
- ✅ Liste der heutigen Check-outs mit Zimmernummern und Zeiten
- ✅ Schneller Buchungszugriff (Doppelklick zum Anzeigen von Details)
- ✅ Zimmerstatusübersicht (Sauber, Schmutzig, Wartung, Außer Betrieb)
- ✅ Anzahl der Ankünfte und Abreisen heute
- ✅ Automatische Aktualisierungsfunktion
- ✅ Anzeige des aktuellen Datums
- ✅ Farbcodierte Statusanzeigen

**Verwendung:**
1. Sehen Sie sich die heutigen Check-ins in der oberen Tabelle an
2. Sehen Sie sich die heutigen Check-outs in der unteren Tabelle an
3. Doppelklicken Sie auf eine Buchung, um vollständige Details anzuzeigen
4. Überwachen Sie den Zimmerstatus im rechten Bereich
5. Das Dashboard wird automatisch aktualisiert, wenn Buchungen geändert werden

---

### 📅 **Buchungsbereich**
Vollständige Reservierungsverwaltung von der Erstellung bis zum Checkout.

**Funktionen:**
- ✅ Neue Buchungen mit Gast- und Zimmerauswahl erstellen
- ✅ Alle Buchungen in einer sortierbaren Tabelle anzeigen
- ✅ Bestehende Buchungen bearbeiten (Daten, Zimmer, Gäste)
- ✅ Buchungen mit Bestätigung löschen
- ✅ Gäste einchecken (Status ändert sich zu "Eingecheckt")
- ✅ Gäste auschecken (Status ändert sich zu "Ausgecheckt")
- ✅ Buchungen stornieren (Status ändert sich zu "Storniert")
- ✅ Echtzeit-Such- und Filterfunktion
- ✅ Buchungsstatusverwaltung (Ausstehend, Bestätigt, Eingecheckt, Ausgecheckt, Storniert)
- ✅ Automatische Preisberechnung einschließlich:
  - Basis-Zimmerpreis
  - Zuschläge für zusätzliche Erwachsene
  - Zuschläge für zusätzliche Kinder
  - Frühstücksgebühren
  - Firmenrabatte
  - Treuekarten-Rabatte
- ✅ Buchungsverlauf-Tracking
- ✅ Gästeinformationsanzeige
- ✅ Zimmerverfügbarkeitsprüfung
- ✅ Verhinderung überlappender Buchungen
- ✅ Mehrere Gäste pro Buchung
- ✅ Frühstücksoption pro Gast

**Verwendung:**
1. Klicken Sie auf "Buchung hinzufügen", um eine neue Reservierung zu erstellen
2. Wählen Sie den Gast aus dem Dropdown oder erstellen Sie einen neuen Gast
3. Wählen Sie Zimmer und Daten
4. Wählen Sie die Anzahl der Erwachsenen und Kinder
5. Fügen Sie bei Bedarf Frühstücksoptionen hinzu
6. Das System berechnet automatisch den Gesamtpreis
7. Speichern Sie die Buchung
8. Verwenden Sie das Suchfeld, um bestimmte Buchungen zu finden
9. Doppelklicken Sie auf eine Buchung, um Details anzuzeigen/zu bearbeiten
10. Rechtsklick für Schnellaktionen (Check-in, Check-out, Stornieren)

---

### 🛏️ **Zimmerbereich**
Verwaltung von Hotelzimmern, Zimmertypen und Zimmerstatus.

**Funktionen:**
- ✅ Alle Zimmer mit aktuellem Status anzeigen
- ✅ Neue Zimmer mit Etage und Nummer hinzufügen
- ✅ Zimmerdetails bearbeiten (Typ, Kapazität, Status)
- ✅ Zimmer löschen (mit Validierung)
- ✅ Zimmerstatus ändern (Sauber, Schmutzig, Wartung, Außer Betrieb)
- ✅ Zimmertypen definieren (Einzelzimmer, Doppelzimmer, Suite, Familienzimmer, Zweibettzimmer)
- ✅ Maximale Anzahl von Erwachsenen und Kindern pro Zimmer festlegen
- ✅ Altersgrenze für Kinder pro Zimmertyp festlegen
- ✅ Basispreiskonfiguration pro Zimmertyp
- ✅ Zimmerbeschreibungen und Notizen
- ✅ Etagenorganisation
- ✅ Zimmerverfügbarkeitsvisualisierung
- ✅ Wartungsplanung
- ✅ Schnelle Statusaktualisierungsschaltflächen

**Verwendung:**
1. Alle Zimmer in der Haupttabelle anzeigen
2. Klicken Sie auf "Zimmer hinzufügen", um ein neues Zimmer zu erstellen
3. Geben Sie Zimmernummer, Etage ein und wählen Sie den Zimmertyp
4. Maximale Kapazität festlegen (Erwachsene und Kinder)
5. Anfangsstatus festlegen
6. Zimmer bearbeiten durch Auswählen und Klicken auf "Bearbeiten"
7. Zimmerstatus für Housekeeping-Koordination ändern
8. Nach Status oder Zimmertyp filtern
9. Verwenden Sie die Registerkarte "Zimmertypen" zur Verwaltung von Zimmerkategorien und Preisen

---

### 👥 **Gästebereich**
Vollständige Gästeprofilmgung und Verlaufsverfolgung.

**Funktionen:**
- ✅ Neue Gästeprofile erstellen
- ✅ Gästeinformationen bearbeiten
- ✅ Gästedatensätze löschen (mit Validierung)
- ✅ Gästekontaktdaten speichern (E-Mail, Telefon)
- ✅ Gästeadressen speichern (Straße, Stadt, Postleitzahl, Land)
- ✅ Treuekartenverwaltung mit Kartennummer
- ✅ Treuekarten-Stufen (Basis, Silber, Gold, Platin, Exklusiv)
- ✅ Automatische Rabattberechnung basierend auf Treueniveau
- ✅ Zuordnung von Firmengästen
- ✅ Ansicht des Gästebuchungsverlaufs
- ✅ Gäste nach Name, E-Mail oder Kartennummer suchen
- ✅ Gästeliste nach Excel/CSV exportieren
- ✅ Gästestatistiken (Gesamtbuchungen, Gesamtausgaben)
- ✅ VIP-Gast-Kennzeichnung

**Verwendung:**
1. Klicken Sie auf "Gast hinzufügen", um ein neues Profil zu erstellen
2. Geben Sie Name, Nachname und Kontaktdaten des Gastes ein
3. Adressinformationen hinzufügen
4. Treuenkartentyp zuweisen, falls zutreffend
5. Mit Firma für Firmengäste verknüpfen
6. Gästebuchungsverlauf anzeigen, indem Sie Gast auswählen und auf "Verlauf" klicken
7. Gäste mit dem Suchfeld suchen
8. Gästedetails bei Bedarf bearbeiten
9. System wendet automatisch Treuerabatte auf neue Buchungen an

**Treuekarten-Vorteile:**
- **Basis**: 0% Rabatt (Standard)
- **Silber**: 5% Rabatt auf Zimmerpreise
- **Gold**: 10% Rabatt auf Zimmerpreise
- **Platin**: 15% Rabatt auf Zimmerpreise
- **Exklusiv**: 20% Rabatt auf Zimmerpreise

---

### 🏢 **Firmenbereich**
Verwaltung von Firmenkunden und Geschäftskonten.

**Funktionen:**
- ✅ Firmenprofile erstellen
- ✅ Firmeninformationen bearbeiten
- ✅ Firmen löschen (mit Validierung)
- ✅ Rechtliche Adressen speichern
- ✅ Rechnungsadressen speichern (kann von rechtlicher Adresse abweichen)
- ✅ Umsatzsteuer-Identifikationsnummer registrieren
- ✅ Firmenspezifische Umsatzsteuersatzkonfiguration
- ✅ Firmenrabattsatz-Einstellungen
- ✅ Gäste mit Firmen verknüpfen
- ✅ Firmenbuchungsverlauf anzeigen
- ✅ Firmenstatistiken und Berichte
- ✅ Automatische Rechnungserstellung mit Firmendetails
- ✅ Mengenpreise für Firmenvereinbarungen

**Verwendung:**
1. Klicken Sie auf "Firma hinzufügen", um einen neuen Firmenkunden zu erstellen
2. Geben Sie Firmenname und Steuerinformationen (USt-IdNr.) ein
3. Rechtliche Adresse festlegen
4. Rechnungsadresse festlegen (falls abweichend)
5. Umsatzsteuersatz konfigurieren (z.B. 19%, 20%)
6. Firmenrabattsatz festlegen (z.B. 15% Rabatt)
7. Gäste mit Firma verknüpfen
8. Alle Buchungen von Firmengästen erhalten automatisch Firmenrabatt
9. Rechnungen enthalten Firmendetails und Umsatzsteuerberechnungen

---

### 💰 **Buchhaltungsbereich**
Umfassende Finanzverwaltung mit mehreren Registerkarten.

**Hauptfunktionen:**
- ✅ Mehrfach-Registerkarten-Oberfläche (Rechnungen, Zahlungen, Tagesabschlüsse, Zusammenfassung)
- ✅ Automatisierung des Tagesabschlusses
- ✅ Manuelle Tagesabschlussoption
- ✅ Finanz-Zusammenfassungs-Dashboard
- ✅ Datumsbereichsfilterung
- ✅ Exportfunktionen
- ✅ Echtzeit-Saldoberechnungen

#### **Rechnungen-Registerkarte:**
- ✅ Alle Rechnungen in chronologischer Reihenfolge anzeigen
- ✅ Rechnungen nach Datumsbereich filtern
- ✅ Rechnungsstatusverwaltung (Ausgestellt, Bezahlt, Storniert)
- ✅ Rechnungsdetails mit Einzelpositionen anzeigen
- ✅ Automatische Rechnungserstellung aus Buchungen
- ✅ Automatische Rechnungsnummern-Erhöhung
- ✅ Umsatzsteuerberechnung und -anzeige
- ✅ Firmenrechnungsbehandlung
- ✅ Gasterechnungsbehandlung
- ✅ Rechnungsstatus bearbeiten
- ✅ Einzelne Rechnung als PDF exportieren
- ✅ Rechnungen drucken
- ✅ Rechnungssuchfunktion

#### **Zahlungen-Registerkarte:**
- ✅ Neue Zahlungen erfassen
- ✅ Alle Zahlungshistorie anzeigen
- ✅ Mehrere Zahlungsmethoden (Bargeld, Kreditkarte, Banküberweisung, Scheck)
- ✅ Teilzahlungsunterstützung
- ✅ Rückerstattungsverarbeitung
- ✅ Zahlungen mit Rechnungen verknüpfen
- ✅ Zahlungsbestätigung
- ✅ Zahlungsdatumsverfolgung
- ✅ Ausstehende Saldorechnung
- ✅ Zahlungsnotizen und Referenzen

#### **Tagesabschlüsse-Registerkarte:**
- ✅ Alle vergangenen Tagesabschlüsse anzeigen
- ✅ Automatischer Abschluss um Mitternacht
- ✅ Manuelle Abschlussauslösung
- ✅ Tägliche Umsatzzusammenfassung
- ✅ Aufschlüsselung nach Bar- und Kartenzahlungen
- ✅ Anzahl der Check-ins und Check-outs
- ✅ Buchungszusammenfassung des Tages
- ✅ Verfolgung ausstehender Rechnungen
- ✅ Abschlussbestätigung
- ✅ Detaillierte Abschlussberichte anzeigen

#### **Zusammenfassungs-Registerkarte:**
- ✅ Gesamtumsatzanzeige (aktueller Monat)
- ✅ Erhaltene Gesamtzahlungen
- ✅ Ausstehender Saldo (unbezahlte Rechnungen)
- ✅ Monat-bis-dato-Statistiken
- ✅ Jahr-bis-dato-Statistiken
- ✅ Visuelle Indikatoren (grün/rot für Gewinn/Verlust)
- ✅ Schnelle Finanzübersicht

**Verwendung:**
1. **Für Rechnungen**: 
   - Datumsbereich auswählen, um Rechnungen anzuzeigen
   - Doppelklicken, um Details anzuzeigen
   - "Status ändern" verwenden, um als bezahlt zu markieren
   - Einzelne Rechnungen über "Als PDF exportieren" exportieren

2. **Für Zahlungen**:
   - Auf "Zahlung hinzufügen" klicken, um neue Zahlung zu erfassen
   - Zugehörige Rechnung auswählen
   - Zahlungsmethode wählen
   - Betrag eingeben (kann Teilbetrag sein)
   - Bei Bedarf Notizen hinzufügen
   - System aktualisiert Rechnungssaldo automatisch

3. **Für Tagesabschluss**:
   - Automatische Abschlüsse jeden Morgen überprüfen
   - Auf "Abschluss durchführen" für manuellen Abschluss klicken
   - Detaillierte Aufschlüsselung der Tagesaktivitäten anzeigen
   - Bei Bedarf Abschlussbericht exportieren

4. **Für Zusammenfassung**:
   - Finanzielle Gesundheit auf einen Blick überwachen
   - Ausstehende Salden überprüfen
   - Monats-/Jahressummen überprüfen
   - Für schnelle finanzielle Entscheidungen verwenden

---

### 📝 **Rechnungsbereich** (Eigenständig)
Dedizierte Rechnungsverwaltung mit erweiterten Funktionen.

**Funktionen:**
- ✅ Neue Rechnungen manuell ausstellen
- ✅ Automatische Rechnungserstellung aus Buchungen
- ✅ Progressive Rechnungsnummerierung
- ✅ Verwaltung von Rechnungsdetailzeilen
- ✅ Mehrere Artikel pro Rechnung
- ✅ Mengen- und Einzelpreiskontrolle
- ✅ Automatische Gesamtberechnung
- ✅ Umsatzsteuerberechnung pro Einzelposten
- ✅ Anpassung des Rechnungskopfes
- ✅ Kundeninformationen auf Rechnung
- ✅ Firmenlogo-Integration
- ✅ Rechnungsvorlagen
- ✅ PDF-Export mit professioneller Formatierung
- ✅ E-Mail-Rechnungsfunktion
- ✅ Rechnungsarchiv

**Verwendung:**
1. Buchung zur Abrechnung auswählen
2. System generiert Rechnung automatisch
3. Einzelposten überprüfen (Zimmergebühren, Frühstück, Extras)
4. Umsatzsteuerberechnungen überprüfen
5. Bestätigen und Rechnung ausstellen
6. An Gast drucken oder per E-Mail senden
7. Historische Rechnungen jederzeit anzeigen

---

### 💳 **Zahlungsbereich** (Eigenständig)
Dedizierte Zahlungsverfolgung und -verarbeitung.

**Funktionen:**
- ✅ Einzelne Zahlungen erfassen
- ✅ Mehrere Zahlungen für eine Rechnung erfassen
- ✅ Zahlungen auf Zahlungsmethoden aufteilen
- ✅ Rückerstattungsverwaltung
- ✅ Zahlungsmethodenverfolgung (Bargeld, Karte, Überweisung, Scheck)
- ✅ Zahlungsbestätigungsbelege
- ✅ Transaktions-ID/Referenzspeicherung
- ✅ Zahlungsdatum und -uhrzeitaufzeichnung
- ✅ Automatische Saldoaktualisierung
- ✅ Zahlungsverlauf pro Rechnung
- ✅ Zahlungsstornierungsfunktion
- ✅ Zahlungsnotizen

**Verwendung:**
1. Auf "Zahlung hinzufügen" klicken
2. Zu zahlende Rechnung auswählen
3. Zahlungsbetrag eingeben
4. Zahlungsmethode wählen
5. Bei Bedarf Transaktionsreferenz hinzufügen
6. Zahlung bestätigen
7. System aktualisiert Rechnungsstatus automatisch
8. Bei Bedarf Zahlungsbeleg drucken

---

### 📊 **Berichtsbereich**
Erweiterte Berichterstattung und Exportfunktionen.

**Funktionen:**
- ✅ Mehrere Berichtstypen:
  - Rechnungsbericht
  - Zahlungsbericht
  - Buchungsbericht
  - Monatszusammenfassung
  - Auslastungsbericht
  - Umsatzbericht
- ✅ Datumsbereichsauswahl
- ✅ Berichtsvorschau vor Export
- ✅ Exportformate:
  - PDF (formatierte Dokumente)
  - Excel (XLSX mit Formeln)
  - CSV (Datenexport)
  - JSON (API-Integration)
  - XML (Systemintegration)
- ✅ Direkt aus Vorschau drucken
- ✅ Benutzerdefinierte Berichtsfilter
- ✅ Geplante Berichtserstellung
- ✅ Berichtsvorlagen
- ✅ Statistikvisualisierung
- ✅ Vergleichsanalyse (Periode zu Periode)

**Verwendung:**
1. Berichtstyp aus Dropdown auswählen
2. Datumsbereich mit Datumsauswahl festlegen
3. Auf "Vorschau generieren" klicken, um Bericht anzuzeigen
4. Daten im Vorschaufenster überprüfen
5. Exportformat auswählen
6. Auf "Exportieren" klicken, um Datei zu speichern
7. Speicherort wählen
8. Exportierte Datei mit entsprechender Anwendung öffnen

**Erklärung der Berichtstypen:**
- **Rechnungsbericht**: Alle Rechnungen für Zeitraum mit Summen und Umsatzsteuer
- **Zahlungsbericht**: Alle erhaltenen Zahlungen mit Methodenaufschlüsselung
- **Buchungsbericht**: Alle Buchungen mit Status und Umsatz
- **Monatszusammenfassung**: Vollständige Finanzübersicht für den Monat
- **Auslastungsbericht**: Zimmerauslastungsraten und Verfügbarkeit
- **Umsatzbericht**: Umsatzanalyse nach Zimmertyp und Datum

---

### 💰 **Revenue-Bereich**
Dynamische Preisgestaltung und Revenue-Management-Tools.

**Funktionen:**
- ✅ Monatliche Kalenderansicht der Preise
- ✅ Preisverwaltung nach Zimmertyp
- ✅ Tägliche Preisanpassung
- ✅ Massenpreisaktualisierungen für Datumsbereiche
- ✅ Saisonale Preisstrategien
- ✅ Wochenend- vs. Wochentagspreise
- ✅ Zusatzpersonengebühren:
  - Preise für zusätzliche Erwachsene
  - Preise für zusätzliche Kinder
  - Konfiguration der Altersgrenze für Kinder
- ✅ Frühstückspreise
- ✅ Preisregelerstellung und -verwaltung
- ✅ Dynamische Tarif anpassungen
- ✅ Auslastungsbasierte Preisgestaltung
- ✅ Preisverlaufsverfolgung
- ✅ Umsatzprognose
- ✅ Visueller Preiskalender

**Verwendung:**
1. Monat mit Navigationspfeilen auswählen
2. Zimmertyp aus Dropdown wählen
3. Aktuelle Preise im Kalenderraster anzeigen
4. Auf ein Datum klicken, um den Preis für diesen Tag zu bearbeiten
5. "Massen-Anwendung" verwenden, um Preise für mehrere Tage festzulegen:
   - Startdatum auswählen
   - Enddatum auswählen
   - Preis eingeben
   - Auf alle Tage im Bereich anwenden
6. Zusatzgebühren festlegen:
   - Preis pro Nacht für zusätzlichen Erwachsenen
   - Preis pro Nacht für zusätzliches Kind
   - Frühstückspreis pro Person
7. Preisänderungen im Kalender überprüfen
8. System verwendet diese Preise automatisch für neue Buchungen

**Preisstrategien:**
- Höhere Preise für Wochenenden und Feiertage festlegen
- Niedrigere Preise für Wochentage zur Steigerung der Auslastung
- Saisonale Anpassungen (Sommer-/Winterpreise)
- Spezielle Veranstaltungspreise
- Frühbucherrabatte
- Last-Minute-Angebote

---

### 🧹 **Housekeeping-Bereich**
Zimmerstatusverwaltung und Reinigungskoordination.

**Funktionen:**
- ✅ Echtzeit-Zimmerstatusübersicht
- ✅ Zimmerreinigungsprotokoll
- ✅ Zimmerstatus ändern:
  - Sauber → Bereit für Gast
  - Schmutzig → Reinigung erforderlich
  - Wartung → In Reparatur
  - Aufenthalt → Gast derzeit im Zimmer
  - Abreise → Checkout-Tag
  - Außer Betrieb → Zimmer nicht verfügbar
- ✅ Prioritäts-Reinigungsliste
- ✅ Reinigungsaufgabenzuweisung
- ✅ Verfolgung der Reinigungsabschlüsse
- ✅ Zeitverfolgung für Reinigungsaufgaben
- ✅ Housekeeping-Leistungskennzahlen
- ✅ Zimmerin spektionsnotizen
- ✅ Wartungsanforderungserstellung
- ✅ Etagenweise Ansicht
- ✅ Schnelle Statusaktualisierungsschaltflächen

**Verwendung:**
1. Alle Zimmer mit aktuellem Status anzeigen
2. Prioritätsliste anzeigen (zuerst Abreisen, dann schmutzige Zimmer)
3. Zimmer zum Aktualisieren auswählen
4. Statusschaltfläche zum Ändern anklicken:
   - "Als sauber markieren", wenn Reinigung abgeschlossen ist
   - "Als schmutzig markieren", wenn Reinigung erforderlich ist
   - "Wartung", wenn Reparatur erforderlich ist
5. Notizen zum Zimmerzustand hinzufügen
6. Reinigungsverlauf anzeigen
7. Zeit für jedes Zimmer verfolgen
8. Reinigungsberichte generieren

**Zimmerstatuswrkfluss:**
- Gast checkt aus → Status: Abreise
- Housekeeping reinigt → Status: Schmutzig → Sauber
- Zimmer bereit für neuen Gast → Status: Sauber
- Gast checkt ein → Status: Aufenthalt
- Gast checkt aus → Zyklus wiederholt sich

---

### ⚙️ **Admin-Bereich**
Systemverwaltung und Konfiguration.

**Funktionen:**

#### **Benutzerverwaltungs-Registerkarte:**
- ✅ Neue Benutzerkonten erstellen
- ✅ Benutzerdetails bearbeiten
- ✅ Benutzer löschen (mit Validierung)
- ✅ Passwortverwaltung (BCrypt-verschlüsselt)
- ✅ Rollenzuweisung:
  - ADMIN (Vollzugriff)
  - MANAGER (Betriebszugriff)
  - RECEPTIONIST (Buchungs- & Gastzugriff)
  - ACCOUNTING (Finanzzugriff)
  - REVENUE (Preiszugriff)
  - HOUSEKEEPER (Zimmerstatuszugriff)
- ✅ Benutzeraktivierung/Deaktivierung
- ✅ Benutzeraktivitätsprotokolle
- ✅ Verfolgung der letzten Anmeldung
- ✅ Passwort-Zurücksetzen-Funktion

#### **Zimmertypen-Registerkarte:**
- ✅ Zimmerkategorien definieren
- ✅ Basispreise pro Zimmertyp festlegen
- ✅ Zimmertypbeschreibungen
- ✅ Kapazitätskonfiguration
- ✅ Ausstattungsliste pro Typ
- ✅ Zimmertyp-Symbole/Bilder
- ✅ Aktive/inaktive Zimmertypen

#### **Preisregeln-Registerkarte:**
- ✅ Preisregeln erstellen
- ✅ Regelpriorit ätsverwaltung
- ✅ Datumsbasierte Regeln
- ✅ Auslastungsbasierte Regeln
- ✅ Saisonale Regeln
- ✅ Spezielle Ereignisregeln
- ✅ Mindestaufenthaltsregeln
- ✅ Höchstaufenthaltsregeln

#### **Externe Dienste-Registerkarte:**
- ✅ OTA-Integrationen konfigurieren:
  - Booking.com
  - Expedia
  - Airbnb
  - Andere Plattformen
- ✅ API-Schlüsselverwaltung
- ✅ API-Endpunktkonfiguration
- ✅ Token-Speicherung (verschlüsselt)
- ✅ Dienststatusüberwachung
- ✅ Synchronisierungseinstellungen
- ✅ Provisionsverfolgung

#### **Hoteleinstellungen-Registerkarte:**
- ✅ Hotelnamenskonfiguration
- ✅ Hoteladresse
- ✅ Kontaktinformationen
- ✅ Steuer-/Umsatzsteuereinstellungen
- ✅ Standardwährung
- ✅ Geschäftszeiten
- ✅ Check-in-/Check-out-Zeiten
- ✅ Stornierungsbedingungen
- ✅ Anzahlungsanforderungen
- ✅ Bankdaten für Rechnungen:
  - Bankname
  - IBAN
  - BIC/SWIFT
- ✅ Logo-Upload
- ✅ E-Mail-Vorlagen
- ✅ Systempräferenzen

**Verwendung:**

1. **Benutzerverwaltung**:
   - Auf "Benutzer hinzufügen" klicken, um Konto zu erstellen
   - Benutzernamen und Anfangspasswort eingeben
   - Entsprechende Rolle zuweisen
   - Benutzer kann Passwort bei erster Anmeldung ändern
   - Benutzer deaktivieren statt löschen für Prüfpfad

2. **Zimmertypen**:
   - Alle Zimmerkategorien definieren, die Ihr Hotel anbietet
   - Basispreise festlegen (können im Revenue-Bereich überschrieben werden)
   - Ausstattung und Funktionen beschreiben
   - Wird im gesamten System zur Zimmerkategorisierung verwendet

3. **Preisregeln**:
   - Regeln für automatische Preisgestaltung erstellen
   - Regeln werden automatisch basierend auf Bedingungen angewendet
   - Regeln mit höherer Priorität überschreiben Regeln mit niedrigerer Priorität
   - Nützlich für komplexe Preisstrategien

4. **Externe Dienste**:
   - API-Anmeldedaten für jede OTA hinzufügen
   - Verbindung testen, um ordnungsgemäße Einrichtung sicherzustellen
   - Synchronisierungsstatus überwachen
   - Provisionen pro Plattform verfolgen

5. **Hoteleinstellungen**:
   - Alle Felder für professionelle Rechnungen ausfüllen
   - Systemweite Standards festlegen
   - Logo für Branding hochladen
   - Geschäftsregeln konfigurieren

---

## 🌐 Mehrsprachige Unterstützung

Die Anwendung unterstützt drei Sprachen mit vollständiger Schnittstellenübersetzung:

- 🇬🇧 **Englisch** - Vollständige Schnittstellenübersetzung
- 🇩🇪 **Deutsch** - Vollständige deutsche Benutzeroberfläche
- 🇮🇹 **Italienisch** - Vollständige italienische Benutzeroberfläche

**Funktionen:**
- ✅ Sprachauswahl bei der Anmeldung
- ✅ Alle Menüs übersetzt
- ✅ Alle Dialoge übersetzt
- ✅ Alle Meldungen übersetzt
- ✅ Datumsformatlokalisierung
- ✅ Währungsformatlokalisierung
- ✅ Zahlenformatlokalisierung

---

## 🔒 Sicherheitsfunktionen

- ✅ Passwortverschlüsselung mit BCrypt
- ✅ Rollenbasierte Zugriffskontrolle (RBAC)
- ✅ Sitzungsverwaltung
- ✅ Prüfpfad für kritische Vorgänge
- ✅ Datenbank-Verbindungsverschlüsselung
- ✅ Eingabevalidierung zur Verhinderung von SQL-Injection
- ✅ Sichere API-Schlüsselspeicherung
- ✅ Benutzeraktivitätsprotokollierung
- ✅ Automatischer Sitzungs-Timeout
- ✅ Passwort-Stärkeanforderungen

---

## 📋 Systemanforderungen

### Mindestanforderungen
- **Arbeitsspeicher (RAM)**: 2 GB
- **Festplattenspeicher**: 200 MB
- **Bildschirmauflösung**: 1024x768 (empfohlen 1366x768 oder höher)
- **Internetverbindung**: Für externe Dienstsynchronisation (optional)
- **Betriebssystem**: Windows 7+, macOS 10.12+, Linux (mit Java-Unterstützung)

### Empfohlene Anforderungen
- **Arbeitsspeicher (RAM)**: 4 GB oder höher
- **Festplattenspeicher**: 500 MB
- **Bildschirmauflösung**: 1920x1080
- **Internetverbindung**: Breitband für Cloud-Backups
- **Betriebssystem**: Windows 10+, macOS 12+, Ubuntu 20.04+

---

## 👥 Benutzerrollen und Berechtigungen

### **ADMIN**
Vollständiger Systemzugriff, einschließlich:
- Alle Bereiche und Funktionen
- Benutzerverwaltung
- Systemkonfiguration
- Datenbankverwaltung
- Sicherheitseinstellungen

### **MANAGER**
Betriebsverwaltungszugriff:
- Dashboard
- Buchungen (erstellen, bearbeiten, ein-/auschecken)
- Zimmer (anzeigen, bearbeiten, Status)
- Gäste (vollständige Verwaltung)
- Firmen (vollständige Verwaltung)
- Buchhaltung (anzeigen, Rechnungen/Zahlungen erstellen)
- Revenue (vollständige Preiskontrolle)
- Berichte (alle Berichte)

### **RECEPTIONIST**
Front-Desk-Operationen:
- Dashboard
- Buchungen (erstellen, bearbeiten, ein-/auschecken)
- Gäste (erstellen, bearbeiten, anzeigen)
- Firmen (anzeigen, Gäste verknüpfen)
- Basisberichte

### **ACCOUNTING**
Finanzoperationen:
- Dashboard (nur Ansicht)
- Buchhaltung (Vollzugriff)
- Rechnungen (vollständige Verwaltung)
- Zahlungen (vollständige Verwaltung)
- Berichte (Finanzberichte)
- Tagesabschlüsse

### **REVENUE**
Preisverwaltung:
- Dashboard (nur Ansicht)
- Buchungen (nur Ansicht)
- Revenue (vollständige Preiskontrolle)
- Preisregeln
- Berichte (Umsatzberichte)

### **HOUSEKEEPER**
Zimmerverwaltung:
- Housekeeping-Bereich (Vollzugriff)
- Zimmerstatusaktualisierungen
- Reinigungsprotokolle
- Wartungsanforderungen

---

## 🔒 Standard-Anmeldedaten

Nach Ausführung des SQL-Skripts können Sie sich anmelden mit:
- **Benutzername**: `admin`
- **Passwort**: `admin123`


 oder
- **Username**: `manager`
- **Password**: `manager1`

⚠️ **WICHTIG**: Ändern Sie das Passwort sofort nach der ersten Anmeldung aus Sicherheitsgründen!

**Passwort ändern:**
1. Als Admin anmelden
2. Zum Admin-Bereich gehen
3. Registerkarte Benutzer auswählen
4. Ihr Benutzerkonto bearbeiten
5. Neues Passwort eingeben
6. Änderungen speichern

---

## ❓ Häufig gestellte Fragen

**F: Die Datenbank stellt keine Verbindung her?**
A: Überprüfen Sie, ob der MySQL/PostgreSQL-Dienst läuft und die Anmeldedaten korrekt sind. Überprüfen Sie, ob der Datenbankname `hotel_booking_system` ist.

**F: Welche Java-Version sollte ich verwenden?**
A: Java 17 oder höher (Java 21 für beste Leistung empfohlen).

**F: Wo werden Dateien gespeichert?**
A: Alle Daten werden in der konfigurierten Datenbank gespeichert. Keine lokalen Dateien außer Konfiguration.

**F: Kann ich die Standarddaten ändern?**
A: Ja, über den Admin-Bereich nach der Anmeldung. Sie können alle Stammdaten hinzufügen/bearbeiten/löschen.

**F: Wie erstelle ich ein Backup?**
A: Verwenden Sie die nativen Backup-Tools Ihrer Datenbank (mysqldump für MySQL, pg_dump für PostgreSQL).

**F: Können mehrere Benutzer gleichzeitig zugreifen?**
A: Ja, das System unterstützt gleichzeitige Benutzer, die auf dieselbe Datenbank zugreifen.

**F: Wie füge ich neue Zimmertypen hinzu?**
A: Admin-Bereich → Registerkarte Zimmertypen → Zimmertyp hinzufügen

**F: Was ist, wenn ich das Admin-Passwort vergesse?**
A: Direkt mit der Datenbank verbinden und Benutzertabelle aktualisieren, oder Datenbankskript erneut ausführen (setzt alle Daten zurück).

**F: Kann ich Rechnungsvorlagen anpassen?**
A: Derzeit ist das Rechnungsformat standard. Anpassung erfordert Code-Änderung.

**F: Wie werden Preise berechnet?**
A: Basiszimmerpreis + (zusätzliche Erwachsene × Erwachsenentarif) + (zusätzliche Kinder × Kindertarif) + (Frühstücksanzahl × Frühstückstarif) - Rabatte (Treue + Firma)

**F: Was passiert um Mitternacht?**
A: Automatischer Tagesabschluss läuft und berechnet die finanzielle Zusammenfassung des Tages.

**F: Kann ich Berichte exportieren?**
A: Ja, in PDF-, Excel-, CSV-, JSON- und XML-Formate über den Berichtsbereich.

---

## 🛠️ Technischer Support

### Häufige Probleme und Lösungen

**Problem: Anwendung startet nicht**
- Lösung: Java ist installiert überprüfen: `java -version`
- Stellen Sie sicher, dass Sie Java 17+ ausführen

**Problem: Datenbankverbindungsfehler**
- Lösung: Überprüfen Sie, ob der Datenbankdienst läuft
- Anmeldedaten in Konfiguration überprüfen
- Datenbankverbindung manuell testen

**Problem: Langsame Leistung**
- Lösung: Datenbankindizes überprüfen
- JVM-Speicher erhöhen: `java -Xmx2G -jar Hotel-Booking-System.jar`
- Datenbankgröße überprüfen und alte Daten bereinigen

**Problem: Anmeldung schlägt fehl**
- Lösung: Benutzername und Passwort überprüfen
- Überprüfen Sie, ob Benutzer in Datenbank aktiv ist
- Passwort bei Bedarf über Datenbank zurücksetzen

**Problem: Preise werden nicht korrekt berechnet**
- Lösung: Revenue-Bereich-Einstellungen überprüfen
- Überprüfen Sie, ob Preisregeln aktiv sind
- Buchungsdetails für korrekte Daten überprüfen

---

## 📚 Zusätzliche Ressourcen

### Tastaturkürzel
- **Strg+N**: Neue Buchung (im Buchungsbereich)
- **Strg+F**: Suchfeld fokussieren
- **Strg+R**: Aktuellen Bereich aktualisieren
- **Strg+P**: Drucken (in Berichten)
- **Strg+S**: Speichern (in Bearbeitungsdialogen)
- **Strg+Q**: Abmelden
- **F5**: Dashboard aktualisieren

### Best Practices
1. **Tägliche Routine**:
   - Dashboard auf heutige Ankünfte/Abreisen überprüfen
   - Check-ins und Check-outs zeitnah durchführen
   - Zimmerstatus aktualisieren, wenn Zimmer gereinigt werden
   - Tagesabschluss jeden Morgen überprüfen

2. **Wöchentliche Aufgaben**:
   - Ausstehende Rechnungen überprüfen
   - Wöchentliche Umsatzberichte generieren
   - Zimmerwartungsstatus überprüfen
   - Preisgestaltung für kommende Zeiträume aktualisieren

3. **Monatliche Aufgaben**:
   - Monatliche Finanzberichte generieren
   - Preisregeln überprüfen und anpassen
   - Auslastungsraten analysieren
   - Datenbank sichern
   - Benutzerzugriff und Rollen überprüfen

4. **Datenverwaltung**:
   - Regelmäßige Datenbank-Backups (täglich empfohlen)
   - Alte Buchungen archivieren (jährlich)
   - Stornierte Buchungen bereinigen (monatlich)
   - Gästeinformationen bei Bedarf aktualisieren

---

## Systeminformationen

**Software-Version**: 1.0
**Veröffentlichungsdatum**: Januar 2026
**Letzte Aktualisierung**: 18. Januar 2026
**Datenbankversion**: 1.0
**Unterstütztes Java**: 17, 21
**Build**: Produktion

---
## Dokumentation 
Ausführliche Informationen findest du auf der [Website](https://giovyangy.github.io/Hotel-Booking-System/index.html).
---
## 📞 Kontakt
Entwickler Giovanni Angileri

Für Fehlermeldungen, Support und Quellcode kontaktieren Sie mich bitte [hier](https://giovyangy.github.io/Lebenlauf/index.html#kontakt)
---

**© 2026 Hotel Buchungsverwaltungssystem. Alle Rechte vorbehalten.**
