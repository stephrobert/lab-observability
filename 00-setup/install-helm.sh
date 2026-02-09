#!/usr/bin/env bash
set -e

echo "=== Installation de Helm ==="

curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

echo "✅ Helm installé"
helm version
