# <PROJEKTNAME>

<Ein Absatz: Was ist das, für wen, was braucht man dafür?>

---

## Über diese Vorlage

Dieses Repository ist eine Vorlage für neue Projekte. Es bringt mit, was sonst gern vergessen wird:

| Datei | Wozu |
| --- | --- |
| `AGENTS.md` | Projektregeln für KI-Agenten, zum Ausfüllen |
| `tests/run_tests.sh` | Einstieg für alle Tests, mit ehrlicher Zählung (übersprungen ist nicht bestanden) |
| `tests/test_beispiel.sh` | Beispieltest als Muster |
| `.github/workflows/tests.yml` | Automatischer Testlauf bei jedem Push auf Linux und macOS |
| `CHANGELOG.md` | Gerüst für das Änderungsprotokoll |
| `.gitignore` | Übliche Ausschlüsse (Zugangsdaten, Logs, Editor-Dateien) |

### Neues Projekt beginnen

1. Auf GitHub bei `gw_projektvorlage` auf **Use this template** klicken und das neue Repository anlegen.
2. Klonen und in `AGENTS.md` alle Stellen in `<SPITZEN_KLAMMERN>` ausfüllen. Abschnitt 4 („Was hier
   gefährlich ist“) zuerst.
3. `tests/test_beispiel.sh` durch den ersten echten Test ersetzen.
4. `./tests/run_tests.sh` ausführen, committen, pushen. Unter **Actions** muss der Lauf grün werden.
5. Diesen Abschnitt „Über diese Vorlage“ aus der `README.md` löschen.

### Bestehendes Projekt nachrüsten

Die Dateien aus der Tabelle in das Projekt kopieren, dann ab Schritt 2 wie oben. Am besten dann, wenn das
Projekt ohnehin angefasst wird.

### Tests schreiben

Ein Test ist eine ausführbare Datei `tests/test_<name>.sh`. Ihr Exit-Code entscheidet:

| Exit-Code | Bedeutung |
| --- | --- |
| `0` | bestanden |
| `77` | übersprungen (die letzte Ausgabezeile nennt den Grund) |
| alles andere | fehlgeschlagen |

Die Tests dürfen in jeder Sprache geschrieben sein oder ein anderes Testwerkzeug aufrufen (PHPUnit, Playwright).
`run_tests.sh` ist nur der gemeinsame Einstieg, damit jeder Agent und der automatische Lauf denselben Befehl
verwenden.

```
./tests/run_tests.sh              # alle Tests
./tests/run_tests.sh beispiel     # nur Tests, deren Dateiname "beispiel" enthält
STRICT=1 ./tests/run_tests.sh     # übersprungene Tests zählen als Fehler (so läuft es automatisch)
```
