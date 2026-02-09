#!/usr/bin/env bash
set -e

echo "=== Installation de Minikube (Linux) ==="

# Télécharger Minikube
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube
rm minikube-linux-amd64

echo "✅ Minikube installé"
minikube version
