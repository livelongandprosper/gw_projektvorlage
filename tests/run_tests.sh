#!/bin/bash
# Gemeinsamer Einstieg für alle Tests des Projekts.
#
# Führt jede ausführbare Datei tests/test_*.sh aus und zählt ehrlich:
#   Exit-Code 0  = bestanden
#   Exit-Code 77 = übersprungen (letzte Ausgabezeile = Grund)
#   sonst        = fehlgeschlagen
#
# Aufruf:
#   ./tests/run_tests.sh            alle Tests
#   ./tests/run_tests.sh <teil>     nur Tests, deren Dateiname <teil> enthält
#   STRICT=1 ./tests/run_tests.sh   übersprungene Tests zählen als Fehler (für den automatischen Lauf)
#
# Exit-Code: 0 = alles bestanden, 1 = mindestens ein Test fehlgeschlagen (oder bei STRICT=1 übersprungen),
#            2 = es wurde kein einziger Test gefunden
#
# Läuft bewusst auch mit der alten Bash 3.2 von macOS.

TESTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$TESTS_DIR/.." && pwd)"
FILTER="${1:-}"
STRICT="${STRICT:-0}"

pass_count=0
fail_count=0
skip_count=0
failed_names=""
skipped_names=""

echo "======================================"
echo "Tests in $TESTS_DIR"
echo "======================================"

for test_file in "$TESTS_DIR"/test_*.sh; do
    [ -f "$test_file" ] || continue
    test_name="$(basename "$test_file")"
    if [ -n "$FILTER" ]; then
        case "$test_name" in
            *"$FILTER"*) ;;
            *) continue ;;
        esac
    fi

    printf '%s ... ' "$test_name"
    if [ ! -x "$test_file" ]; then
        echo "FEHLGESCHLAGEN (Datei ist nicht ausführbar: chmod +x $test_name)"
        fail_count=$((fail_count + 1))
        failed_names="$failed_names
  - $test_name: nicht ausführbar"
        continue
    fi

    output="$(cd "$PROJECT_DIR" && "$test_file" 2>&1)"
    rc=$?
    if [ "$rc" -eq 0 ]; then
        echo "OK"
        pass_count=$((pass_count + 1))
    elif [ "$rc" -eq 77 ]; then
        reason="$(printf '%s\n' "$output" | tail -n 1)"
        echo "ÜBERSPRUNGEN ($reason)"
        skip_count=$((skip_count + 1))
        skipped_names="$skipped_names
  - $test_name: $reason"
    else
        echo "FEHLGESCHLAGEN (Exit-Code $rc)"
        printf '%s\n' "$output" | tail -n 30 | sed 's/^/    /'
        fail_count=$((fail_count + 1))
        failed_names="$failed_names
  - $test_name"
    fi
done

echo "======================================"
echo "Ergebnis: $pass_count bestanden, $fail_count fehlgeschlagen, $skip_count übersprungen"
if [ -n "$skipped_names" ]; then
    echo "Übersprungen:$skipped_names"
fi
if [ -n "$failed_names" ]; then
    echo "Fehlgeschlagen:$failed_names"
fi
echo "======================================"

if [ $((pass_count + fail_count + skip_count)) -eq 0 ]; then
    echo "FEHLER: Kein Test gefunden. Ein Projekt ohne Tests gilt nicht als geprüft." >&2
    exit 2
fi
if [ "$fail_count" -gt 0 ]; then
    exit 1
fi
if [ "$skip_count" -gt 0 ]; then
    if [ "$STRICT" = "1" ]; then
        echo "STRICT=1: Übersprungene Tests zählen als Fehler." >&2
        exit 1
    fi
    echo "ACHTUNG: Nicht alle Tests wurden ausgeführt. Übersprungen ist nicht bestanden."
fi
exit 0
