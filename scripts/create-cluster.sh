#!/usr/bin/env bash
# Creates the cluster and verifies it.
set -euo pipefail
cd "$(dirname "$0")/.."

kind create cluster --name devops-cluster --config=config.yml
kubectl cluster-info --context kind-devops-cluster
kubectl wait --for=condition=Ready nodes --all --timeout=120s
kubectl get nodes
kubectl get node devops-cluster-control-plane --show-labels | grep ingress-ready
