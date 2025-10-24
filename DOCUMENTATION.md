# Daily Log - macOS Workspace Automation

**Datum:** 24. Oktober 2025  
**Autor:** Steven Noack
**Thema:** Automatisches Starten und Positionieren von Programmen auf macOS

🚀 **[Download komplettes Repository auf GitHub](https://github.com/stevennoack/macos-workspace-automation)** ⭐ Gib dem Projekt einen Star!

---

## 📋 Inhaltsverzeichnis

- [Problem](#problem)
- [Lösung](#lösung)
- [Quick-Start (3 Minuten)](#quick-start-3-minuten)
- [Schritt 1: Fenster-Positionen auslesen](#schritt-1-fenster-positionen-auslesen)
- [Schritt 2: Ermittelte Programme und Positionen](#schritt-2-ermittelte-programme-und-positionen)
- [Schritt 3: Finales Workspace-Script](#schritt-3-finales-workspace-script)
- [Schritt 4: Als Programm speichern](#schritt-4-als-programm-speichern)
- [Schritt 5: Autostart einrichten](#schritt-5-autostart-einrichten-optional)
- [Workspace erweitern und anpassen](#workspace-erweitern-und-anpassen)
- [Lessons Learned](#lessons-learned)
- [Nächste Schritte](#nächste-schritte)
- [Zusätzliche Ideen](#zusätzliche-ideen-für-fortgeschrittene)

---

## 🎯 Problem

Tägliches manuelles Öffnen und Anordnen von Programmen auf zwei Monitoren war zeitaufwendig und nervig. Jeden Morgen mussten die gleichen Apps gestartet und an die exakt gleichen Positionen geschoben werden.

**Zeit verschwendet:** 5-10 Minuten täglich = **30-60 Stunden pro Jahr!** ⏰

## 💡 Lösung

Erstellung eines **AppleScript-basierten Startup-Scripts**, das alle Programme automatisch startet und an die korrekten Positionen verschiebt. Kein zusätzliches Tool nötig - nur native macOS-Funktionen!

**Ergebnis:** Perfekter Workspace in 3 Sekunden. Jeden Tag. 🚀

### 📸 So sieht's aus

![Workspace Vorher-Nachher](screenshots/before-after.png)
*Links: Chaos nach dem Login. Rechts: Perfekt organisiert nach einem Klick.* 

> **Screenshot fehlt noch?** Mach einen Screenshot deines perfekt eingerichteten Workspaces und speichere ihn als `screenshots/before-after.png`

---

## ⚡ Quick-Start (3 Minuten)

**Willst du sofort loslegen?** Hier ist die Kurzversion:

1. **Download Repository**
   ```bash
   git clone https://github.com/stevennoack/macos-workspace-automation.git
   cd macos-workspace-automation
   ```

2. **Fenster-Positionen auslesen**
   - Öffne `scripts/read-window-positions.scpt` im Script-Editor
   - Klicke auf Play ▶
   - Kopiere die Ausgabe

3. **Dein Workspace-Script erstellen**
   - Öffne `scripts/launch-workspace.scpt`
   - Ersetze die Beispiel-Apps mit deinen Apps
   - Füge die Positionen aus Schritt 2 ein
   - Speichere als "Programm" (wichtig!)

4. **Fertig!** 
   - Doppelklick auf die gespeicherte App
   - Alle Fenster öffnen sich an der richtigen Stelle

**Das war's!** Weiterlesen für Details und Anpassungen.

📺 **Video-Tutorial:** [Coming Soon] - Ich erstelle gerade ein Video-Tutorial, das den kompletten Prozess zeigt. Abonniere den Newsletter für Updates!

---

## Schritt 1: Fenster-Positionen auslesen

### Auslese-Script

Dieses Script zeigt alle aktuell geöffneten Fenster mit ihren exakten Positionen und Größen an:

```applescript
set output to ""

tell application "System Events"
    repeat with p in (every process whose visible is true)
        try
            set pName to name of p
            set wCount to count windows of p
            if wCount > 0 then
                set output to output & "========================================" & return
                set output to output & "App: " & pName & " (" & wCount & " Fenster)" & return
                set output to output & "========================================" & return
                
                repeat with i from 1 to wCount
                    try
                        tell window i of p
                            set wName to its name
                            set {x, y} to its position
                            set {w, h} to its size
                            set output to output & "Fenster " & i & ": " & wName & return
                            set output to output & "  Position: x=" & x & ", y=" & y & return
                            set output to output & "  Größe: " & w & " x " & h & return & return
                        end tell
                    on error
                        -- Fenster überspringen, wenn Fehler
                    end try
                end repeat
            end if
        end try
    end repeat
end tell

return output
```

### ⚠️ Wichtige Voraussetzungen

- **Berechtigung für "Bedienungshilfen"** im Script-Editor muss erteilt sein:
  - Systemeinstellungen → Datenschutz & Sicherheit → Bedienungshilfen
  - Script-Editor hinzufügen und aktivieren
- Ergebnis erscheint im **"Ergebnis"-Fenster** (nicht "Ereignisse"!)
- Mit `return` statt `log` funktioniert die Ausgabe zuverlässiger

### 🔧 Anwendung

1. Script-Editor öffnen (`Programme → Dienstprogramme → Script-Editor`)
2. Code einfügen
3. **Play-Button ▶** drücken
4. Ergebnis im unteren Fenster ablesen

---

## Schritt 2: Ermittelte Programme und Positionen

### 🖥️ Aktuelle Workspace-Konfiguration (2 Monitore)

| App | Fenster | Position | Größe |
|-----|---------|----------|-------|
| **Finder** | "dev" | x=2540, y=207 | 1218 x 665 |
| **Notes** | Alle iCloud Notizen | x=1832, y=31 | 719 x 464 |
| **Comet** | Browser | x=45, y=31 | 2080 x 1299 |
| **Wispr Flow** | Status | x=1060, y=1140 | 440 x 300 |
| **Visual Studio Code** | To-Do Liste | x=6, y=222 | 2026 x 1203 |
| **Docker Desktop** | MCP Toolkit | x=754, y=97 | 1740 x 1323 |

**Hinweis:** Visual Studio Code wird im System als "Electron" erkannt, da es auf dem Electron-Framework basiert.

---

## Schritt 3: Finales Workspace-Script

### 🚀 Komplettes Startup-Script

```applescript
-- Programme starten
tell application "Finder" to activate
delay 0.5
tell application "Notes" to activate
delay 0.5
tell application "Comet" to activate
delay 0.5
tell application "Wispr Flow" to activate
delay 0.5
tell application "Visual Studio Code" to activate
delay 1
tell application "Docker Desktop" to activate
delay 2

-- Fenster positionieren
tell application "System Events"
    
    -- Finder: dev
    tell process "Finder"
        set position of window "dev" to {2540, 207}
        set size of window "dev" to {1218, 665}
    end tell
    
    -- Notes
    tell process "Notes"
        set position of window 1 to {1832, 31}
        set size of window 1 to {719, 464}
    end tell
    
    -- Comet (Browser)
    tell process "Comet"
        set position of window 1 to {45, 31}
        set size of window 1 to {2080, 1299}
    end tell
    
    -- Wispr Flow
    tell process "Wispr Flow"
        set position of window "Status" to {1060, 1140}
        set size of window "Status" to {440, 300}
    end tell
    
    -- Visual Studio Code
    tell process "Electron"
        set position of window 1 to {6, 222}
        set size of window 1 to {2026, 1203}
    end tell
    
    -- Docker Desktop
    tell process "Docker Desktop"
        set position of window 1 to {754, 97}
        set size of window 1 to {1740, 1323}
    end tell
    
end tell

display notification "Workspace geladen!" with title "Fertig!"
```

### 📝 Script-Erklärung

**Teil 1: Programme starten**
- Jede App wird mit `tell application` gestartet
- `delay` sorgt für Wartezeit, damit Apps Zeit zum Laden haben
- Längere Delays für schwerere Apps (z.B. Docker Desktop: 2 Sekunden)

**Teil 2: Fenster positionieren**
- `tell process` adressiert den laufenden Prozess
- `set position` setzt die X/Y-Koordinaten
- `set size` setzt Breite und Höhe
- Fenster können per Index (`window 1`) oder Name (`window "dev"`) angesprochen werden

**Teil 3: Notification**
- Zeigt eine Systemnachricht, wenn alles fertig ist

---

## Schritt 4: Als Programm speichern

### 💾 Script in ausführbare App umwandeln

1. **Script-Editor:** `Datei → Sichern` (⌘+S)
2. **Dateiformat:** "Programm" auswählen ⚠️ **Sehr wichtig!**
3. **Name:** z.B. "Start-Workspace"
4. **Speicherort:** Desktop oder Programme-Ordner
5. **Sichern** klicken

**Ergebnis:** 
- Eine ausführbare Datei `Start-Workspace.app` 
- Per Doppelklick startbar
- Verhält sich wie jede andere macOS-App

### 🎨 Optional: Custom Icon

Das App-Icon kann später über "Informationen" → Icon-Bereich angepasst werden.

---

## Schritt 5: Autostart einrichten (Optional)

### ⚙️ Automatisch beim Login starten

**Vorgehen:**

1. **Systemeinstellungen** öffnen
2. **Allgemein** → **Anmeldeobjekte**
   - (Bei älteren macOS: **Benutzer & Gruppen** → Tab "Anmeldeobjekte")
3. **+ Button** klicken
4. `Start-Workspace.app` vom Desktop auswählen
5. **Hinzufügen**

**Ergebnis:** 
- Workspace startet automatisch bei jedem Login
- Alle Programme und Fenster werden perfekt positioniert
- Sofort produktiv, ohne manuelle Setup-Zeit

### ⏸️ Temporär deaktivieren

- Toggle-Schalter in den Anmeldeobjekten ausschalten
- Oder: Beim Login ⇧ (Shift) gedrückt halten

---

## Workspace erweitern und anpassen

### 🔄 Einfacher Workflow für neue Programme

#### Beispiel: Aktivitätsanzeige hinzufügen

**Schritt-für-Schritt:**

#### 1️⃣ Alle Programme anordnen
- Aktivitätsanzeige öffnen
- An gewünschte Position schieben
- Größe anpassen
- Alle anderen Programme wie gewünscht platzieren

#### 2️⃣ Auslese-Script ausführen
- Script-Editor öffnen
- Das Auslese-Script ausführen (▶ Play)
- **Ergebnis kopieren** (⌘+A, dann ⌘+C)

#### 3️⃣ Prozessnamen identifizieren

Beispiel-Ausgabe:
```
========================================
App: Activity Monitor (1 Fenster)
========================================
Fenster 1: Aktivitätsanzeige (Alle Prozesse)
  Position: x=2100, y=800
  Größe: 900 x 600
```

⚠️ **Wichtig:** Der **Prozessname** ist "Activity Monitor" (englisch!), nicht "Aktivitätsanzeige"

#### 4️⃣ Haupt-Script erweitern

**Programme starten - Ergänzung:**
```applescript
tell application "Activity Monitor" to activate
delay 0.5
```

**Fenster positionieren - Ergänzung:**
```applescript
-- Aktivitätsanzeige
tell process "Activity Monitor"
    set position of window 1 to {2100, 800}
    set size of window 1 to {900, 600}
end tell
```

#### 5️⃣ Script neu speichern
- `Datei → Sichern` (⌘+S)
- Fertig! 🎉

---

## 📚 Wichtige Hinweise für Anpassungen

### App-Namen vs. Prozessnamen

| Deutsche App-Bezeichnung | App-Name (zum Starten) | Prozessname (zum Positionieren) |
|-------------------------|------------------------|----------------------------------|
| Aktivitätsanzeige | `Activity Monitor` | `Activity Monitor` |
| Systemeinstellungen | `System Settings` | `System Settings` |
| Kalender | `Calendar` | `Calendar` |
| Mail | `Mail` | `Mail` |
| Finder | `Finder` | `Finder` |
| Safari | `Safari` | `Safari` |
| Visual Studio Code | `Visual Studio Code` | `Electron` ⚠️ |

**Tipp:** Im Auslese-Script wird der korrekte Prozessname angezeigt!

### 🪟 Fenster-Referenzierung

**Methode 1: Per Index** (einfach)
```applescript
set position of window 1 to {x, y}
set position of window 2 to {x, y}
```

**Methode 2: Per Name** (präzise)
```applescript
set position of window "dev" to {x, y}
set position of window "Status" to {x, y}
```

**Wann was verwenden?**
- Index → für Apps mit dynamischen Fensternamen
- Name → für Apps mit festen, vorhersagbaren Fensternamen

### ⏱️ Timing beachten

**Warum sind Delays wichtig?**
- Apps brauchen Zeit zum Starten
- Fenster können erst positioniert werden, wenn sie existieren
- Bei zu kurzen Delays: Positionierung schlägt fehl

**Faustregel:**
- Leichte Apps (Finder, Notes): `delay 0.5`
- Standard-Apps (Browser, Editor): `delay 1`
- Schwere Apps (Docker, IDEs): `delay 2`

---

## 🛠️ Typische Erweiterungen

### Weitere häufig genutzte Programme

```applescript
-- Safari
tell application "Safari" to activate
delay 0.5

-- Terminal
tell application "Terminal" to activate
delay 0.5

-- Slack
tell application "Slack" to activate
delay 1

-- Spotify
tell application "Spotify" to activate
delay 0.5

-- Mail
tell application "Mail" to activate
delay 0.5

-- Kalender
tell application "Calendar" to activate
delay 0.5
```

### Mehrere Fenster einer App

```applescript
-- Wenn du z.B. 2 VS Code Fenster hast:
tell process "Electron"
    -- Hauptfenster auf Monitor 1
    set position of window 1 to {0, 0}
    set size of window 1 to {1920, 1080}
    
    -- Zweitfenster auf Monitor 2
    set position of window 2 to {1920, 0}
    set size of window 2 to {1920, 1080}
end tell
```

### Dateien/Projekte automatisch öffnen

```applescript
-- Bestimmtes VS Code Projekt öffnen
do shell script "code ~/Projects/my-project"

-- Bestimmte Datei öffnen
tell application "TextEdit"
    open "/Users/username/Documents/notes.txt"
end tell
```

---

## 💡 Lessons Learned

### ✅ Was funktioniert gut

- `return` ist zuverlässiger als `log` für Ausgaben
- Bedienungshilfen-Berechtigung ist essentiell
- Electron-basierte Apps (VS Code, Cursor, Obsidian, etc.) heißen im Prozess "Electron"
- `delay` zwischen App-Starts ist wichtig für zuverlässiges Positionieren
- Fenster können flexibel per Name oder Index angesprochen werden
- **Prozessnamen sind oft englisch, auch wenn die App deutsch heißt**

### 🔄 Workflow für Änderungen

1. ✏️ Fenster manuell anordnen
2. 🔍 Auslese-Script ausführen
3. 📋 Werte ins Haupt-Script kopieren
4. 💾 Speichern
5. ✅ Testen
6. 🎉 Fertig!

### 🆚 Alternative Ansätze (nicht verwendet)

| Tool | Preis | Vorteil | Nachteil |
|------|-------|---------|----------|
| **Moom Classic** | ~10€ | GUI, einfach | Kostenpflichtig, proprietär |
| **Rectangle Pro** | ~10€ | Viele Features | Kostenpflichtig |
| **BetterSnapTool** | ~3€ | Günstig | Weniger flexibel |
| **Stage Manager** | Gratis | Native Lösung | Zu unflexibel |
| **Spaces** | Gratis | Native Lösung | Keine App-spezifische Positionierung |

### ⭐ Vorteile der Script-Lösung

- ✅ **Kostenlos** - keine Lizenzgebühren
- ✅ **Vollständig anpassbar** - jede Position, jede App
- ✅ **Keine zusätzliche Software nötig** - nur native macOS-Tools
- ✅ **Versionierbar** - Script kann in Git gespeichert werden
- ✅ **Unabhängig** - keine Abhängigkeit von Drittanbieter-Updates
- ✅ **Portabel** - Script funktioniert auf jedem Mac
- ✅ **Transparent** - du siehst genau, was passiert

---

## 📝 Nächste Schritte

### Sofort

- [ ] Start-Workspace.app testen
- [ ] Optional: Zu Anmeldeobjekten hinzufügen
- [ ] Bei Bedarf: Positionen anpassen

### Geplant

- [ ] **Aktivitätsanzeige hinzufügen**
- [ ] Terminal mit in den Workspace aufnehmen
- [ ] Browser-Tabs automatisch öffnen

### Optional

- [ ] Mehrere Workspace-Profile für verschiedene Arbeitsszenarien erstellen
- [ ] Script in Git-Repository versionieren
- [ ] Dokumentation für Team teilen

---

## 🚀 Zusätzliche Ideen für Fortgeschrittene

### Mehrere Workspace-Profile

Erstelle verschiedene Apps für unterschiedliche Kontexte:

```
Start-Workspace-Coding.app
  └─ VS Code, Terminal, Docker, Browser mit Docs

Start-Workspace-Meeting.app
  └─ Zoom, Kalender, Notes, Slack

Start-Workspace-Writing.app
  └─ Obsidian, Spotify, Safari mit Recherche-Tabs

Start-Workspace-Design.app
  └─ Figma, Photoshop, Finder mit Assets
```

### Intelligente Erweiterungen

**Spotify mit bestimmter Playlist:**
```applescript
tell application "Spotify"
    play track "spotify:playlist:37i9dQZF1DXcBWIGoYBM5M"
end tell
```

**Browser mit spezifischen Tabs:**
```applescript
tell application "Safari"
    open location "https://github.com"
    open location "https://claude.ai"
    open location "https://stackoverflow.com"
end tell
```

**Projekte automatisch öffnen:**
```applescript
do shell script "code ~/Projects/main-project"
do shell script "open ~/Documents/Notes.md"
```

### Integration mit anderen Tools

**Kombination mit Keyboard Maestro:**
- Trigger: Shortcut oder Zeit-basiert
- Aktion: Shell-Script ausführen
- Vorteil: Noch mehr Automatisierung

**Integration in BetterTouchTool:**
- Custom Trigger (z.B. Vier-Finger-Tap)
- Script als Shell-Command ausführen

**Trigger über Shortcuts.app:**
- Shortcut erstellt, der das AppleScript ausführt
- Kann per Siri gestartet werden
- Automation-Trigger: Zeit, Ort, NFC

---

## 📸 Screenshots & Visuals

**Möchtest du dieses Projekt noch anschaulicher machen?** Hier sind Ideen für Screenshots, die du hinzufügen kannst:

### Empfohlene Screenshots

1. **before-after.png**
   - Splitscreen: Links chaotischer Desktop, rechts perfekt organisiert
   - Zeigt den visuellen Impact der Lösung

2. **script-editor.png**
   - Screenshot des Auslese-Scripts im Script-Editor
   - Mit Ausgabe-Fenster unten (zeigt die Fenster-Positionen)

3. **app-icon.png**
   - Deine fertige Start-Workspace.app im Finder
   - Zeigt das finale Produkt

4. **system-preferences.png**
   - Anmeldeobjekte mit der hinzugefügten App
   - Beweist, dass Auto-Start funktioniert

5. **demo.gif** (Bonus!)
   - Animiertes GIF: Klick auf die App → alle Fenster öffnen sich
   - Super für GitHub README und Social Media

**Wo speichern?** 
```
macos-workspace-automation/
└── screenshots/
    ├── before-after.png
    ├── script-editor.png
    ├── app-icon.png
    ├── system-preferences.png
    └── demo.gif
```

**Tools für Screenshots:**
- Built-in: ⌘+Shift+4 (Bereich), ⌘+Shift+5 (erweitert)
- GIF: [Kap](https://getkap.co/) (kostenlos, Open Source)
- Annotation: [CleanShot X](https://cleanshot.com/) (Premium)

---

## 📊 Zusammenfassung

### Status
✅ **Erfolgreich implementiert**

### Aufwand
⏱️ **~30 Minuten** (inkl. Testing)

### Technologie
- AppleScript
- macOS System Events
- Native macOS-Funktionen

### Erweiterbarkeit
⭐⭐⭐⭐⭐ **Sehr einfach** - nur Copy & Paste

### Komplexität
📘 **Anfänger-freundlich** mit guter Dokumentation

---

## 👥 Perfekt für

- 💻 **Entwickler** - schneller Arbeitsplatz-Setup
- ⚡ **Power-User** - maximale Produktivität
- 🎯 **Produktivitäts-Enthusiasten** - Automatisierung-Fans
- 🖥️ **Zwei-Monitor-Nutzer** - perfekte Fenster-Verwaltung
- 🏢 **Remote-Worker** - konsistenter Workspace
- 🎨 **Designer** - organisierte Tool-Anordnung

---

## 🔗 Weiterführende Ressourcen

### Apple Dokumentation
- [AppleScript Language Guide](https://developer.apple.com/library/archive/documentation/AppleScript/Conceptual/AppleScriptLangGuide/)
- [System Events Scripting](https://developer.apple.com/documentation/coreservices/system_events)

### Community
- [AppleScript Reddit](https://reddit.com/r/applescript)
- [MacScripter Forum](https://www.macscripter.net)

### Tools
- [Script Debugger](https://latenightsw.com/sd8/) - Professioneller AppleScript-Editor
- [UI Browser](https://pfiddlesoft.com/uibrowser/) - UI-Element-Inspektor

---

## 📞 Support & Feedback

Bei Fragen oder Verbesserungsvorschlägen:
- Issue auf GitHub erstellen
- In der Community diskutieren
- Eigene Varianten teilen

---

**Viel Erfolg mit deinem automatisierten Workspace!** 🎉

*Dokumentation erstellt am 24. Oktober 2025*
