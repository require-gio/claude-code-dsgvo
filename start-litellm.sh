#!/usr/bin/env bash
# Startet den LiteLLM-Proxy auf http://0.0.0.0:4000 mit der Config aus litellm/config.yaml.
# Vorher MUSS `source ./setenv-azure-openai.sh` ausgeführt worden sein,
# damit AZURE_API_KEY, AZURE_API_BASE und LITELLM_MASTER_KEY gesetzt sind.

set -euo pipefail

if [[ -z "${AZURE_API_KEY:-}" || -z "${AZURE_API_BASE:-}" || -z "${LITELLM_MASTER_KEY:-}" ]]; then
  echo "Fehler: AZURE_API_KEY / AZURE_API_BASE / LITELLM_MASTER_KEY sind nicht gesetzt."
  echo "Bitte zuerst:  source ./setenv-azure-openai.sh"
  exit 1
fi

cd "$(dirname "$0")"
exec litellm --config litellm/config.yaml --port 4000
