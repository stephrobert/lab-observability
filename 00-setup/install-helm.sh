#!/usr/bin/env bash
set -euo pipefail

# Helm 4, version épinglée : celle avec laquelle les modules ont été testés.
HELM_VERSION="v4.3.3"
# Somme publiée par le projet Helm pour cette archive :
# https://get.helm.sh/helm-v4.3.3-linux-amd64.tar.gz.sha256sum
HELM_SHA256="6cdf79e68da335e67f615c89c9ff090ff4733dbfef5ee8fd5f93ffbdd7460656"
INSTALL_DIR="${INSTALL_DIR:-/usr/local/bin}"

echo "=== Installation de Helm ${HELM_VERSION} (Linux amd64) ==="

archive="helm-${HELM_VERSION}-linux-amd64.tar.gz"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

curl -fsSLo "$tmp/$archive" "https://get.helm.sh/$archive"
echo "${HELM_SHA256}  $tmp/$archive" | sha256sum --check --quiet
tar -xzf "$tmp/$archive" -C "$tmp" linux-amd64/helm

if [ -w "$INSTALL_DIR" ]; then
    install -m 0755 "$tmp/linux-amd64/helm" "$INSTALL_DIR/helm"
else
    sudo install -m 0755 "$tmp/linux-amd64/helm" "$INSTALL_DIR/helm"
fi

echo "✅ Helm installé dans $INSTALL_DIR"
"$INSTALL_DIR/helm" version
