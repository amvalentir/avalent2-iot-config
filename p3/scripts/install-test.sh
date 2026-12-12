#!/bin/bash

set -e

# if [ "$EUID" -ne 0 ]; then
#     echo "Run as root: sudo $0"
#     exit 1
# fi

# apt-get update
# apt-get install -y curl ca-certificates

if ! command -v docker &>/dev/null; then
    # curl -fsSL https://get.docker.com | sh
    echo "Aș instala Docker"
fi

# systemctl enable --now docker

if ! command -v k3d &>/dev/null; then
    # curl -s https://raw.githubusercontent.com/k3d-io/k3d/main/install.sh | bash
    echo "Aș instala K3d"
fi

if ! command -v kubectl &>/dev/null; then
    # curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
    # install -m 0755 kubectl /usr/local/bin/kubectl
    # rm kubectl
    echo "Aș instala kubectl"
fi

# docker --version
# k3d version
# kubectl version --client