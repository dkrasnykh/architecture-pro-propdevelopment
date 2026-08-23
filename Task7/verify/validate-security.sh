#!/usr/bin/env bash
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

kubectl apply -f "${DIR}/01-create-namespace.yaml"
kubectl apply -f "${DIR}/gatekeeper/constraint-templates/"

sleep 10

kubectl apply -f "${DIR}/gatekeeper/constraints/"

"${DIR}/verify/verify-admission.sh"

echo "constraints installed:"
kubectl get constraints