#!/usr/bin/env bash
set -e

echo "=== Déploiement complet de la stack observabilité ==="

# Vérifier le contexte Kubernetes
CONTEXT=$(kubectl config current-context)
echo "Contexte Kubernetes : $CONTEXT"
read -p "Continuer ? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 1
fi

# Créer les namespaces
kubectl create namespace observability --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace otel-demo --dry-run=client -o yaml | kubectl apply -f -

# Ajouter les repos Helm
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo add open-telemetry https://open-telemetry.github.io/opentelemetry-helm-charts
helm repo update

echo
echo "=== 1/6 OpenTelemetry Demo ==="
helm upgrade --install otel-demo open-telemetry/opentelemetry-demo \
  -n otel-demo \
  -f 01-demo-app/values.yaml \
  --wait

echo
echo "=== 2/6 Prometheus ==="
helm upgrade --install prometheus prometheus-community/prometheus \
  -n observability \
  -f 02-prometheus/helm-values/prometheus-minimal.yaml \
  --wait

echo
echo "=== 3/6 Grafana ==="
helm upgrade --install grafana grafana/grafana \
  -n observability \
  -f 03-grafana/helm-values/grafana.yaml \
  --wait

echo
echo "=== 4/6 Alertmanager ==="
helm upgrade --install prometheus prometheus-community/prometheus \
  -n observability \
  -f 02-prometheus/helm-values/prometheus-minimal.yaml \
  -f 04-alerting/helm-values/alertmanager.yaml \
  --wait

echo
echo "=== 5/6 Loki Stack ==="
helm upgrade --install loki grafana/loki-stack \
  -n observability \
  -f 05-loki/helm-values/loki-stack.yaml \
  --wait

echo
echo "=== 6/6 Tempo + OTel Collector ==="
helm upgrade --install tempo grafana/tempo \
  -n observability \
  -f 06-tempo/helm-values/tempo.yaml \
  --wait

helm upgrade --install otel-collector open-telemetry/opentelemetry-collector \
  -n observability \
  -f 06-tempo/otel-collector/values.yaml \
  --wait

echo
echo "=== Déploiement terminé ==="
echo
echo "Accès aux services :"
echo "  Grafana      : $(minikube service grafana -n observability --url 2>/dev/null || echo 'kubectl port-forward svc/grafana 3000:80 -n observability')"
echo "  Prometheus   : $(minikube service prometheus-server -n observability --url 2>/dev/null || echo 'kubectl port-forward svc/prometheus-server 9090:80 -n observability')"
echo "  Demo App     : $(minikube service otel-demo-frontendproxy -n otel-demo --url 2>/dev/null || echo 'kubectl port-forward svc/otel-demo-frontendproxy 8080:8080 -n otel-demo')"
echo
echo "Credentials Grafana : admin / admin"
