#!/bin/bash

set -e

echo "== Check namespace labels =="
kubectl get ns audit-zone --show-labels

echo
echo "== Insecure manifests should be rejected =="

for file in Task7/insecure-manifests/*.yaml; do
  echo
  echo "Testing insecure manifest: $file"

  if kubectl apply -f "$file"; then
    echo "ERROR: $file was accepted, but should be rejected"
    kubectl delete -f "$file" --ignore-not-found=true
    exit 1
  else
    echo "OK: $file was rejected"
  fi
done

echo
echo "== Secure manifests should be accepted =="

kubectl apply -f Task7/secure-manifests/

echo
echo "== Current pods in audit-zone =="
kubectl get pods -n audit-zone

echo
echo "Admission verification completed successfully"