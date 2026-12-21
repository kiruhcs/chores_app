---
name: clean-architecture
description: Plane und implementiere neue Features, Module, Architekturänderungen und größere Refactorings in kleinen Schritten mit klaren Zuständigkeiten und überprüfbaren Ergebnissen.
---

# Änderungen modular umsetzen

## Einsatz

Nutze diesen Ablauf für Features, neue Module, Architekturänderungen und Refactorings.
Bei kleinen Einzeiler-Fixes oder reinen Rückfragen entfällt er.

## Pflichtablauf vor der Implementierung

1. Kläre Ziel und Umfang anhand des Auftrags und des aktuellen Codes.
   - Beschreibe das gewünschte Verhalten mit einem prüfbaren Beispiel.
   - Benenne betroffene Einstiegspunkte, Datenquellen und bestehende Schnittstellen.
   - Halte fest, was unverändert bleiben muss.
   - Frage nur nach, wenn eine offene Entscheidung die Umsetzung wesentlich verändert.
2. Erstelle einen kurzen Plan mit den notwendigen Änderungen in ihrer Abhängigkeitsreihenfolge.
   Prüfe vorhandene Module, Tests, Projektanweisungen und Skripte des betroffenen Teilprojekts.
3. Zerlege den Plan in kleine, einzeln überprüfbare Schritte.
   Ordne jedem Schritt eine konkrete Prüfung mit erwartetem Ergebnis zu.
   Plane bei Fehlerkorrekturen einen reproduzierbaren Regressionstest ein.
4. Beginne erst danach mit der Implementierung.
   Prüfe jeden Schritt, bevor du den nächsten darauf aufbaust.

## Zuständigkeiten

- Halte fachliche Regeln unabhängig von Widgets, Netzwerk und persistentem Speicher.
- Übergib Eingaben explizit und liefere nachvollziehbare Ergebnisse zurück.
- Halte den Zustand an einer Stelle und leite angezeigte Werte daraus ab.
- Trenne Ereignisverarbeitung, Zustandsänderung und Darstellung.
- Beschränke die UI auf Eingaben, Ausgabe und Rückmeldungen.
- Prüfe externe Daten an der Systemgrenze und behandle ungültige Eingaben gezielt.
- Erhalte bestehende URLs, Datenformate und Importverträge, sofern der Auftrag sie nicht ändert.

## Modulgrenzen

- Nutze die vorhandene Projektstruktur und erweitere das kleinste zuständige Modul.
- Exportiere nur die Funktionen und Daten, die andere Module tatsächlich benötigen.
- Richte Abhängigkeiten von der Oberfläche zur Fachlogik aus.
- Vermeide zirkuläre Imports. Löse sie durch eine klare Zuständigkeit für gemeinsame Logik.
- Führe neue Abstraktionen nur für konkrete Anforderungen oder reale Wiederverwendung ein.
- Prüfe vor neuen Abhängigkeiten, ob vorhandene Funktionen oder Plattform-APIs ausreichen.
- Ändere generierte Dateien über ihre Quelle und den dokumentierten Generator.
- Trenne Aufgabenmodelle in `lib/models` vom Zustand in `lib/provider` und den Widgets.

## Verifikation vor Abschluss

1. Ermittle die tatsächlich eingerichteten Prüfungen für den betroffenen Bereich.
   Lies die passenden Paket-Skripte, CI-Konfigurationen und Testanleitungen.
2. Führe alle zutreffenden Prüfungen aus und kontrolliere Ausgabe und Exitcode.
   - Build des betroffenen Teilprojekts
   - Typecheck mit der vorhandenen Konfiguration
   - Lint für den geänderten Bereich
   - Tests für Normalfall, Randfälle und Fehlerpfade
3. Führe `flutter analyze` und `flutter test` aus. Baue das betroffene Ziel, etwa mit `flutter build apk --debug` für Android.
   Prüfe den betroffenen Bildschirm und die Speicherung geänderter Aufgaben.
4. Behebe Fehler deiner Änderung an der Ursache und wiederhole die betroffenen Prüfungen.
   Deaktiviere keine Tests oder Regeln, um ein positives Ergebnis zu erhalten.
5. Unterscheide bestandene, fehlgeschlagene, blockierte und nicht eingerichtete Prüfungen.
   Nenne bei Blockaden die Ursache und den noch offenen Nachweis.

## Diff und Übergabe

- Prüfe `git status --short`, `git diff` und `git diff --cached` auf unerwartete Änderungen.
- Prüfe mit `git diff --check` und `git diff --cached --check` auf Formatierungsfehler.
- Bewahre fremde Änderungen. Entferne eigene temporäre Dateien aus dem Diff.
- Vermeide beiläufige Umbenennungen, Formatierungen und Änderungen außerhalb des Auftrags.
- Berichte kurz über das Ergebnis, die ausgeführten Prüfungen und offene Risiken.
