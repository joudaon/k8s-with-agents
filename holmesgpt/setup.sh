#!/bin/bash

set -euo pipefail

# ─────────────────────────────────────────────────────────────
# 🧹 Delete existing clusters (if any)
# ─────────────────────────────────────────────────────────────
echo "🧹 Deleting existing clusters (if any)..."
kind delete clusters -A || true

# ─────────────────────────────────────────────────────────────
# 🔧 Create master and slave clusters
# ─────────────────────────────────────────────────────────────
echo "🛠️ Creating 'holmesgpt' cluster..."
kind create cluster --config clusters/holmesgpt.yaml

# ─────────────────────────────────────────────────────────────
# 🌐 Install Ollama (https://github.com/otwld/ollama-helm)
# ─────────────────────────────────────────────────────────────
echo "🌐 Installing Ollama..."
helm repo add otwld https://helm.otwld.com/
helm repo update
helm install ollama otwld/ollama --namespace ollama --create-namespace

# ─────────────────────────────────────────────────────────────
# 🌐 Install holmesgpt agent
# ─────────────────────────────────────────────────────────────
echo "🌐 Installing holmesgpt agent..."
helm repo add robusta https://robusta-charts.storage.googleapis.com
helm repo update
helm install holmes robusta/holmes -f values.yaml -n holmesgpt --create-namespace --wait

echo "✅ holmesgpt agent installation completed."