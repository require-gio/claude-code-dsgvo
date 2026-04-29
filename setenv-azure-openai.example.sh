#!/bin/zsh
# Kopiere diese Datei nach `setenv-azure-openai.sh` und trage deine echten Werte ein.
# Aufruf:  source ./setenv-azure-openai.sh

# Azure OpenAI – Schlüssel aus dem Azure Portal (Keys + Endpoint deines Deployments)
export AZURE_API_KEY="DEIN_AZURE_API_KEY"

# Vollständige URL deines Deployments inkl. /chat/completions und api-version
export AZURE_API_BASE="https://<deine-resource>.openai.azure.com/openai/deployments/<dein-deployment>/chat/completions?api-version=2025-01-01-preview"

# Frei wählbares Master-Key-Token, mit dem sich Claude Code gegen LiteLLM authentifiziert
export LITELLM_MASTER_KEY="sk-1234567890"

echo "Azure OpenAI Variablen gesetzt."
