#!/usr/bin/env bash
# Aktiviert eine der vorbereiteten Claude-Code-Konfigurationen,
# indem die passende settings.<provider>.json nach .claude/settings.json kopiert wird.
#
# Aufruf:  ./use-config.sh [aws-bedrock|azure-openai|ollama-local|ollama-remote]

set -euo pipefail

PROVIDER="${1:-}"
CLAUDE_DIR="$(cd "$(dirname "$0")" && pwd)/.claude"

if [[ -z "$PROVIDER" ]]; then
  echo "Verwendung: $0 [aws-bedrock|azure-openai|ollama-local|ollama-remote]"
  echo ""
  echo "Verfügbare Konfigurationen:"
  ls -1 "$CLAUDE_DIR"/settings.*.json 2>/dev/null | sed -E 's|.*/settings\.([^.]+)\.json|  - \1|'
  exit 1
fi

SRC="$CLAUDE_DIR/settings.${PROVIDER}.json"
DST="$CLAUDE_DIR/settings.json"

if [[ ! -f "$SRC" ]]; then
  echo "Fehler: $SRC existiert nicht."
  exit 1
fi

cp "$SRC" "$DST"
echo "✔ Aktive Konfiguration: $PROVIDER"
echo "   ($DST)"
echo ""
echo "Bitte stelle sicher, dass alle Platzhalter (DEIN_*) in der Datei ersetzt sind."
