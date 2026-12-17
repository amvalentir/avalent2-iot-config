#!/bin/bash

set -e
set -o pipefail

if [ "$EUID" -ne 0 ]
    then echo "Run with: sudo bash install.sh" >&2; echo ""
    exit 1
fi
DIR=$(cd "$(dirname "$0")" && pwd)

if [ -f "$DIR/check_resource.sh" ]
    then bash "$DIR/check_resource.sh" 30 15 4
fi

apt-get update
apt-get install -y curl ca-certificates

if ! command -v docker &>/dev/null
    then curl -fsSL https://get.docker.com | sh
fi

systemctl enable --now docker

if ! command -v helm &>/dev/null
    then curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
fi

if ! command -v k3d &>/dev/null; then
    curl -fsSL https://raw.githubusercontent.com/k3d-io/k3d/main/install.sh | bash
fi

if ! command -v kubectl &>/dev/null; then
    curl -fsSLo kubectl https://dl.k8s.io/release/v1.35.5/bin/linux/amd64/kubectl
    install -m 0755 kubectl /usr/local/bin/kubectl
    rm kubectl
fi

if [ -n "${SUDO_USER:-}" ] && [ "$SUDO_USER" != root ]; then
    usermod -aG docker "$SUDO_USER"
    echo "Reconnect or run 'newgrp docker' to activate permissions."
fi

echo "===== INSTALLED VERSIONS ====="

docker --version
k3d version
kubectl version --client
helm version --short