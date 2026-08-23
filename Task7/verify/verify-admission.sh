#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

kubectl apply -f "${DIR}/01-create-namespace.yaml"

echo "insecure manifests:"
for manifest in "${DIR}"/insecure-manifests/*.yaml; do
  if kubectl apply --dry-run=server -f "${manifest}" >/tmp/verify-admission.out 2>&1; then
    echo "FAIL: ${manifest} was accepted"
    cat /tmp/verify-admission.out
    exit 1
  fi
  echo "OK: ${manifest} was rejected"
done

echo "secure manifests:"
for manifest in "${DIR}"/secure-manifests/*.yaml; do
  kubectl apply --dry-run=server -f "${manifest}"
  echo "OK: ${manifest} passed"
done

echo "validation completed"