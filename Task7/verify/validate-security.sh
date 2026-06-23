#!/bin/bash

set -e

echo "== PodSecurity labels =="
kubectl get ns audit-zone -o jsonpath='{.metadata.labels}' | jq

echo
echo "== Gatekeeper pods =="
kubectl get pods -n gatekeeper-system

echo
echo "== ConstraintTemplates =="
kubectl get constrainttemplates

echo
echo "== Constraints =="
kubectl get constraints

echo
echo "== Gatekeeper constraint details =="
kubectl describe K8sDisallowPrivileged disallow-privileged-containers || true
kubectl describe K8sDisallowHostPath disallow-hostpath-volumes || true
kubectl describe K8sRequiredSecurityContext require-non-root-and-readonly-rootfs || true

echo
echo "== Secure pods =="
kubectl get pods -n audit-zone -o wide