#!/usr/bin/env bash
# Einmalig auf dem Server ausführen (nach dem Ansible-Playbook).
set -euo pipefail

mkdir -p ~/.kube
sudo cp /etc/rancher/k3s/k3s.yaml ~/.kube/config
sudo chown "$USER" ~/.kube/config
chmod 600 ~/.kube/config
export KUBECONFIG=~/.kube/config

curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

helm repo add argo https://argoproj.github.io/argo-helm
helm repo update
helm upgrade --install argocd argo/argo-cd -n argocd --create-namespace --wait --timeout 10m

kubectl apply -f https://raw.githubusercontent.com/ErkanBarann/k3s-platform/main/argocd/root-app.yaml
kubectl get applications -n argocd
