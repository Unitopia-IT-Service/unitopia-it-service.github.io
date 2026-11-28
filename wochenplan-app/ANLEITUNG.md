# Wochenplan-App – Schritt für Schritt

**Prinzip:** Du bearbeitest den Plan nur am PC (nach Anmeldung). Die Android-App zeigt ihn nur an und aktualisiert sich selbst (beim Öffnen und alle 30 Sekunden). Die Daten liegen in Supabase (kostenlos).

Die Menünamen bei Supabase und Netlify können sich leicht ändern. Sinngemäß findest du alles.

## Teil 0 – Erst ausprobieren (ohne alles)
Doppelklick auf `index.html`. Solange in `config.js` nichts steht, läuft ein Testmodus: Du kannst alles bearbeiten, es wird nur in diesem Browser gespeichert und nicht synchronisiert.

## Teil 1 – Datenbank bei Supabase einrichten
1. Auf **supabase.com** ein Konto anlegen und **New project** wählen (Name „Wochenplan“, ein Datenbank-Passwort, Region Frankfurt).
2. Links **SQL Editor → New query**. Den kompletten Inhalt von `supabase.sql` einfügen und **Run** klicken.
3. Links **Authentication → Users → Add user → Create new user**. Deine E-Mail und ein Passwort eintragen und **Auto Confirm User** anhaken. Das ist dein PC-Zugang zum Bearbeiten.
4. **Wichtig:** Unter **Authentication → Sign In / Providers** die Option **Allow new users to sign up** ausschalten. So kann sich niemand anderes ein Konto anlegen.
5. Links **Project Settings → API** (oder oben „Connect“). Dort **Project URL** und den **anon / publishable Key** kopieren.
6. `config.js` mit einem Texteditor öffnen und beide Werte zwischen die Anführungszeichen einfügen. Speichern.

## Teil 2 – Online stellen (nötig für die Handy-App, braucht HTTPS)
Einfachste Variante: **Netlify Drop**
1. Den ZIP entpacken, sodass ein Ordner `wochenplan-app` entsteht.
2. Auf **app.netlify.com/drop** gehen, ein Konto anlegen und den **ganzen Ordner** ins Feld ziehen.
3. Du bekommst eine Adresse wie `https://irgendwas.netlify.app`. Das ist deine App-Adresse.
4. Wenn du später etwas änderst (z. B. `config.js`), ziehst du den Ordner einfach erneut hinein.

(Alternative: GitHub Pages mit deinem GitHub-Konto, oder Cloudflare Pages.)

## Teil 3 – Am PC bearbeiten
1. Adresse im Browser öffnen, oben rechts **Anmelden**, E-Mail und Passwort aus Teil 1, Schritt 3.
2. Jetzt erscheinen **Neuer Wochenplan** und **Drucken / PDF**.
3. **Eintragen:** Mit der Maus in einer Spalte über die gewünschte Zeit ziehen (oder einfach klicken).
4. **Tage:** Im Fenster mehrere Tage anhaken, oder **Mo–So** drücken. Der Eintrag erscheint dann an allen gewählten Tagen.
5. **Schnellauswahl:** Frühstück, Kochen, Mittagessen, Abendessen, Medikation setzen Titel und Farbe.
6. **Speiseplan:** Beim Mittagessen in **Notiz / Speiseplan** das Gericht eintragen, z. B. „Kartoffelpüree, Gurkensalat, Rührei mit Speck“. Es steht dann im Kasten.
7. **Neue Woche:** Knopf **Neuer Wochenplan**. Du kannst die Einträge der Vorwoche übernehmen.
8. **PDF:** **Drucken / PDF**, als Drucker „Als PDF speichern“ wählen. Das PDF ist weiß, A4 quer, mit kräftigen Farben.
9. Oben rechts steht „gespeichert ✓“, sobald die Änderung in der Datenbank ist.

## Teil 4 – Android-App installieren
1. Auf dem Handy in **Chrome** die App-Adresse öffnen. **Nicht anmelden.** Dann ist es nur Ansicht.
2. Chrome-Menü (⋮) → **App installieren** (oder **Zum Startbildschirm hinzufügen**).
3. Das Symbol liegt jetzt auf dem Startbildschirm und öffnet sich wie eine App.
4. Oben steht „Jetzt: …“ und „Als Nächstes: …“, eine rote Linie zeigt die aktuelle Uhrzeit. Tippen auf einen Kasten zeigt den vollen Text (ohne Bearbeiten).

## Teil 5 (optional) – Echte APK-Datei
Mit **pwabuilder.com** die App-Adresse eingeben und das Android-Paket erzeugen. Für den Alltag reicht Teil 4.

## Hinweise
- Es gilt „zuletzt gespeichert gewinnt“. Bearbeite am besten immer nur an einem Gerät gleichzeitig.
- Ohne Internet zeigt das Handy den zuletzt geladenen Stand.
- Die App sendet keine Mitteilungen um 21 Uhr. Dafür am besten einen Android-Wecker oder eine Erinnerung im Kalender nutzen.
