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
echo "🛠️ Creating 'kagent' cluster..."
kind create cluster --config kagent.yaml

# ─────────────────────────────────────────────────────────────
# 🌐 Install kagent
# ─────────────────────────────────────────────────────────────
echo "🌐 Installing kagent..."
helm repo add kagent https://kagent-dev.github.io/kagent
helm upgrade --install kagent-crds kagent/kagent-crds -n kagent --create-namespace --wait
helm upgrade --install kagent kagent/kagent -n kagent --create-namespace --wait

echo "✅ kagent installation completed."
