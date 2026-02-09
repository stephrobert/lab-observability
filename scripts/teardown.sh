#!/usr/bin/env bash
set -e

echo "=== Nettoyage de la stack observabilité ==="

# Supprimer les releases Helm
helm uninstall otel-collector -n observability 2>/dev/null || true
helm uninstall tempo -n observability 2>/dev/null || true
helm uninstall loki -n observability 2>/dev/null || true
helm uninstall grafana -n observability 2>/dev/null || true
helm uninstall prometheus -n observability 2>/dev/null || true
helm uninstall otel-demo -n otel-demo 2>/dev/null || true

# Supprimer les namespaces
kubectl delete namespace observability --ignore-not-found
kubectl delete namespace otel-demo --ignore-not-found

echo "✅ Nettoyage terminé"
