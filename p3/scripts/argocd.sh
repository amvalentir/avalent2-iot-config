#!/bin/bash

set -e
set -o pipefail

echo "This could take some moments"

ARGOCD_VERSION="v3.6.4"

kubectl apply -n argocd --server-side --force-conflicts \
  -f "https://raw.githubusercontent.com/argoproj/argo-cd/${ARGOCD_VERSION}/manifests/install.yaml"

kubectl wait --for=condition=Available deployment --all -n argocd --timeout=300s
kubectl rollout status statefulset/argocd-application-controller -n argocd --timeout=300s

kubectl get pods -n argocd

echo "Argo CD admin password:"
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d; echo

echo "UI: run in another terminal: kubectl port-forward svc/argocd-server -n argocd 8080:443"
echo "Then open https://localhost:8080 (user: admin)"