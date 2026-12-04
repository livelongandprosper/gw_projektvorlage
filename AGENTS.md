# AGENTS.md – Projektregeln für <PROJEKTNAME>

Diese Datei beschreibt, was nur für dieses Projekt gilt. Die allgemeinen Regeln (Belegen statt behaupten,
Ausführen statt lesen, Tests als Schranke, im Zweifel behalten, ehrlicher Abschluss) stehen in der globalen
Regeldatei aus `gw_agent_regeln` und gelten zusätzlich.

<!-- Beim Anlegen eines Projekts: alle Stellen in <SPITZEN_KLAMMERN> ausfüllen, Unpassendes löschen.
     Kurz halten. Was hier nicht steht, soll der Agent nicht raten müssen. -->

## 1. Worum es geht

- **Zweck:** <Ein bis zwei Sätze: Was tut das Projekt, für wen?>
- **Läuft auf:** <z. B. Shared Hosting ohne root, PHP 8.1+, OXID 7, WordPress 6.x, macOS und Linux>
- **Sprache:** Deutsch für Kommentare, Meldungen, Dokumentation und Commit-Nachrichten.

## 2. Aufbau

- <Wichtigste Dateien und Ordner mit je einem Satz>
- <Was darf nicht angefasst werden, z. B. generierte Dateien, Kundendaten, Konfigurationen>

## 3. Technische Regeln

- <Zielversionen und was daraus folgt, z. B. „muss mit Bash 3.2 laufen“, „kein PHP über 8.1“>
- <Projektspezifische Fallen, jeweils mit dem Grund>

## 4. Was hier gefährlich ist

<!-- Der wichtigste Abschnitt. Was kann in diesem Projekt Daten kosten oder eine Website lahmlegen? -->

- <z. B. „Löscht Dateien auf dem Kundenserver: nur nach Muster X, bei Unklarheit behalten“>
- <z. B. „Schreibt in die Live-Datenbank: vorher Sicherung, Rückweg dokumentieren“>

## 5. Tests

- Einstieg: `./tests/run_tests.sh` (führt alle `tests/test_*.sh` aus). Vor jedem Commit ausführen.
- Jede Änderung am Verhalten bekommt einen Test, der ohne die Änderung fehlschlägt.
- Übersprungene Tests werden im Abschlussbericht genannt.
- <Was die Tests brauchen, z. B. Test-Datenbank root/root auf localhost, und wie man es einstellt>
- Bei jedem Push laufen die Tests automatisch auf Linux und macOS (`.github/workflows/tests.yml`).

## 6. Änderungen dokumentieren

- Jede Änderung am Verhalten steht in `CHANGELOG.md` unter der nächsten Version
  ([Keep a Changelog](https://keepachangelog.com/de/1.0.0/), Semantic Versioning).
- Geänderte Bedienung, Optionen oder Einrichtung zusätzlich in `README.md`.

## 7. Versionen und Veröffentlichung

- <Wo steht die Versionsnummer? Wie wird veröffentlicht?>
- Ein Tag (`vX.Y.Z`) wird erst gesetzt, wenn der automatische Testlauf grün ist. Veröffentlichte Tags werden
  nicht verschoben.
