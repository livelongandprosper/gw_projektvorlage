#!/bin/bash
# Beispieltest - durch den ersten echten Test des Projekts ersetzen.
#
# Muster für einen guten Test: etwas wirklich ausführen und das Ergebnis mit der Erwartung vergleichen.
# Exit-Code 0 = bestanden, 77 = übersprungen (letzte Ausgabezeile = Grund), sonst fehlgeschlagen.
# Der Test wird aus dem Projektordner heraus gestartet.

fail() {
    echo "FEHLER: $*" >&2
    exit 1
}

skip() {
    echo "$*"
    exit 77
}

# Voraussetzungen prüfen und sonst ehrlich überspringen, statt stillschweigend zu bestehen
command -v bash >/dev/null 2>&1 || skip "bash nicht gefunden"

# Arbeitsordner, der am Ende wieder verschwindet
work_dir="$(mktemp -d "${TMPDIR:-/tmp}/test_beispiel.XXXXXX")" || fail "Arbeitsordner konnte nicht angelegt werden"
trap 'rm -rf "$work_dir"' EXIT

# 1. Ausführen
printf 'zeile eins\nzeile zwei\n' > "$work_dir/eingabe.txt"
cp "$work_dir/eingabe.txt" "$work_dir/kopie.txt" || fail "Kopieren fehlgeschlagen"

# 2. Ergebnis mit dem Ausgangszustand vergleichen
cmp -s "$work_dir/eingabe.txt" "$work_dir/kopie.txt" || fail "Kopie weicht vom Original ab"
[ "$(wc -l < "$work_dir/kopie.txt" | tr -d ' ')" = "2" ] || fail "Kopie hat nicht zwei Zeilen"

# 3. Auch den Fehlerfall prüfen: Das Erwartete muss scheitern, wenn die Voraussetzung fehlt
if cp "$work_dir/gibt_es_nicht.txt" "$work_dir/x.txt" 2>/dev/null; then
    fail "Kopieren einer fehlenden Datei hätte scheitern müssen"
fi

exit 0
