#!/usr/bin/env bash
# Installs Docker, kubectl v1.28.0 and Kind v0.23.0 on Ubuntu (amd64).
set -euo pipefail

sudo apt update && sudo apt upgrade -y
sudo apt install -y docker.io curl
sudo systemctl enable --now docker
sudo usermod -aG docker "$USER"

curl -fLo /tmp/kubectl https://dl.k8s.io/release/v1.28.0/bin/linux/amd64/kubectl
sudo install -m 0755 /tmp/kubectl /usr/local/bin/kubectl

curl -fLo /tmp/kind https://kind.sigs.k8s.io/dl/v0.23.0/kind-linux-amd64
sudo install -m 0755 /tmp/kind /usr/local/bin/kind

kind --version
kubectl version --client
echo "Log out and back in (or run 'newgrp docker') before creating the cluster."
