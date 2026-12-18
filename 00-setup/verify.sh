#!/usr/bin/env bash
set -e

echo "=== Vérification des prérequis ==="
echo

check_command() {
    if command -v "$1" &> /dev/null; then
        VERSION=$($2 2>&1 | head -1)
        echo "✅ $1 : $VERSION"
        return 0
    else
        echo "❌ $1 : non installé"
        return 1
    fi
}

ERRORS=0

check_command "minikube" "minikube version" || ERRORS=$((ERRORS+1))
check_command "kubectl" "kubectl version --client" || ERRORS=$((ERRORS+1))
check_command "helm" "helm version --short" || ERRORS=$((ERRORS+1))
check_command "docker" "docker --version" || ERRORS=$((ERRORS+1))

echo
echo "=== Vérification des ressources ==="

# Vérifier la RAM disponible
if command -v free &> /dev/null; then
    TOTAL_RAM=$(free -g | awk '/^Mem:/{print $2}')
    # minikube démarre avec 10 Go : il faut de la marge pour le poste.
    if [ "$TOTAL_RAM" -ge 12 ]; then
        echo "✅ RAM : ${TOTAL_RAM} Go au total"
    else
        echo "⚠️  RAM : ${TOTAL_RAM} Go au total (12 Go recommandés, dont 10 pour minikube)"
    fi
fi

echo
if [ $ERRORS -eq 0 ]; then
    echo "✅ Tous les prérequis sont satisfaits !"
    echo
    echo "Prochaine étape :"
    echo "  minikube start --memory=10240 --cpus=4 --driver=docker"
else
    echo "❌ $ERRORS prérequis manquant(s)"
    echo
    echo "Installation :"
    echo "  - Minikube : https://minikube.sigs.k8s.io/docs/start/"
    echo "  - kubectl  : https://kubernetes.io/docs/tasks/tools/"
    echo "  - Helm     : https://helm.sh/docs/intro/install/"
    exit 1
fi
