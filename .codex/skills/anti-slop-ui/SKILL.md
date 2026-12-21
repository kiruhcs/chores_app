---
name: anti-slop-ui
description: Gestalte neue Oberflächen, Redesigns und Änderungen an Layout, CSS oder Komponenten mit den vorhandenen Design-Tokens und prüfe Bedienbarkeit und Barrierefreiheit.
---

# Eigenständige Oberflächen gestalten

## Einsatz

Nutze diesen Ablauf für neue Ansichten, Redesigns und sichtbare Änderungen an Komponenten.
Bei einem kleinen Einzeiler-Fix oder einer reinen Rückfrage entfällt er.

## Vor dem ersten Code

1. Lies den Auftrag und die Produktbeschreibung der betroffenen Ansicht.
   Benenne die Zielgruppe, ihre wichtigste Aufgabe und die primäre Aktion.
2. Lies die einschlägige `DESIGN.md`, falls vorhanden, und die vorhandenen Design-Tokens.
   Prüfe `ThemeData` und `ColorScheme` in `lib/main.dart`.
   Lies zusätzlich die Styles und Struktur der betroffenen Komponenten.
3. Vergleiche die Ansicht mit einer verwandten Ansicht im Repo.
   Halte fest, welche Navigation, Schriftarten und Interaktionsmuster du übernimmst.
4. Lege vor der Umsetzung die visuelle Hierarchie kurz im Arbeitsplan fest.
   - Typografie bestimmt die Reihenfolge von Titel, Kernaussage und Details.
   - Farbe kennzeichnet Hauptaktion, Auswahl und Rückmeldung.
   - Abstände gruppieren zusammengehörige Inhalte und trennen Abschnitte.
5. Lege fest, wie sich diese Reihenfolge auf schmalen Displays verhält.
   Wähle dafür echte Inhalte aus den unterstützten Sprachversionen.

## Gestaltung und Umsetzung

- Nutze die vorhandenen Tokens für Farben, Typografie, Abstände und Konturen.
- Definiere fehlende Werte einmal als benannte Tokens im engsten passenden Geltungsbereich.
- Vermeide fest codierte Farben und magische Zahlen außerhalb der Tokens.
- Nutze den vorhandenen Abstandsrhythmus für Innenabstände, Zeilen und Abschnittswechsel.
- Ordne vergleichbare Werte an gemeinsamen Kanten an, etwa Zahlen in einer Liste.
- Setze eine klare Hauptaktion pro Handlungsschritt. Stufe Nebenaktionen sichtbar ab.
- Vermeide verschachtelte Karten. Gliedere Inhalte mit Überschriften, Abstand und Trennlinien.
- Verzichte auf austauschbare SaaS-Verläufe, Glow und dekorative Schatten ohne Funktion.
- Nutze Grafiken dort, wo sie Information vermitteln, etwa einen Verlauf oder Vergleich.
- Halte Icon-Familie, Strichstärke, Größe und Ausrichtung konsistent.
- Beschrifte ungewohnte Symbole und gib reinen Icon-Buttons einen zugänglichen Namen.
- Nutze die vorgesehenen Bedienelemente der Plattform für Navigation und Aktionen.
- Begrenze lokale Styles auf die betroffene Ansicht. Prüfe gemeinsame Stile auf Nebenwirkungen.

## Randfälle prüfen

Prüfe jeden anwendbaren Zustand mit echten oder gezielt simulierten Daten.

- [ ] Laden zeigt Fortschritt oder einen ruhigen Platzhalter ohne große Layoutsprünge.
- [ ] Der Leerzustand erklärt den nächsten Schritt, etwa das Zurücksetzen eines Filters.
- [ ] Fehler bleiben lesbar und bieten eine passende Aktion zum Wiederholen oder Korrigieren.
- [ ] Prüfe lange deutsche Texte und mehrzeilige Titel, außerdem Aufgaben mit langen Namen und wiederkehrenden Terminen.
- [ ] Bei 320 dp Breite und doppelter Textgröße bleiben alle Aktionen erreichbar.
- [ ] Tab und Umschalt+Tab folgen der visuellen Reihenfolge. Der Fokus ist stets sichtbar.
- [ ] Dialoge halten den Fokus, schließen mit Escape und geben den Fokus an den Auslöser zurück.
- [ ] Namen, Rollen und Zustände stimmen im Accessibility-Baum.
- [ ] Text erreicht 4,5:1 Kontrast, große Schrift und erforderliche UI-Konturen mindestens 3:1.
- [ ] Auswahl und Fehler sind auch ohne Farbe erkennbar.
- [ ] Bewegungen berücksichtigen die Systemeinstellung für reduzierte Bewegung.

## Selbst-Review

1. Öffne die fertige Ansicht auf schmalen und breiten Zielgeräten.
2. Führe die Hauptaufgabe per Touch und, wo unterstützt, per Tastatur durch. Prüfe alle betroffenen Sprachen.
3. Vergleiche die Ansicht mit der geplanten Hierarchie. Entferne überflüssige Dekoration.
4. Korrigiere gefundene Probleme und prüfe die betroffenen Zustände erneut.
5. Nenne geprüfte Ansichten und verbleibende Lücken im Abschlussbericht.
