#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
group=${1:?Supply the resource group}
cluster=${2:?Supply the cluster name}
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export KUBECONFIG="$work/config"
az aks get-credentials --resource-group "$group" --name "$cluster" --file "$KUBECONFIG"
chart=../../charts/hello
helm lint "$chart"
helm upgrade --install hello "$chart" --namespace sandbox --create-namespace --atomic --wait --timeout 5m
kubectl rollout status deployment/hello -n sandbox --timeout=120s
helm test hello -n sandbox --logs --timeout 2m
