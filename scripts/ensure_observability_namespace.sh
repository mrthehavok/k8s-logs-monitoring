#!/usr/bin/env bash
set -euo pipefail

if kubectl get namespace observability >/dev/null 2>&1; then
  echo "Namespace 'observability' already exists."
else
  kubectl create namespace observability
  echo "Namespace 'observability' created."
fi
