```bash
aleksei@aleksei-pc:/data/dev/projects/education/yandex_architecture/architecture-pro-propdevelopment-sprint-5$ ./Task7/verify/verify-admission.sh 
== Check namespace labels ==
NAME         STATUS   AGE    LABELS
audit-zone   Active   150m   kubernetes.io/metadata.name=audit-zone,pod-security.kubernetes.io/audit-version=latest,pod-security.kubernetes.io/audit=restricted,pod-security.kubernetes.io/enforce-version=latest,pod-security.kubernetes.io/enforce=restricted,pod-security.kubernetes.io/warn-version=latest,pod-security.kubernetes.io/warn=restricted

== Insecure manifests should be rejected ==

Testing insecure manifest: Task7/insecure-manifests/01-privileged-pod.yaml
Error from server (Forbidden): error when creating "Task7/insecure-manifests/01-privileged-pod.yaml": pods "pod-privileged" is forbidden: violates PodSecurity "restricted:latest": privileged (container "app" must not set securityContext.privileged=true), allowPrivilegeEscalation != false (container "app" must set securityContext.allowPrivilegeEscalation=false), unrestricted capabilities (container "app" must set securityContext.capabilities.drop=["ALL"]), runAsNonRoot != true (pod or container "app" must set securityContext.runAsNonRoot=true), seccompProfile (pod or container "app" must set securityContext.seccompProfile.type to "RuntimeDefault" or "Localhost")
OK: Task7/insecure-manifests/01-privileged-pod.yaml was rejected

Testing insecure manifest: Task7/insecure-manifests/02-hostpath-pod.yaml
Error from server (Forbidden): error when creating "Task7/insecure-manifests/02-hostpath-pod.yaml": pods "pod-hostpath" is forbidden: violates PodSecurity "restricted:latest": allowPrivilegeEscalation != false (container "app" must set securityContext.allowPrivilegeEscalation=false), unrestricted capabilities (container "app" must set securityContext.capabilities.drop=["ALL"]), restricted volume types (volume "host-root" uses restricted volume type "hostPath"), runAsNonRoot != true (pod or container "app" must set securityContext.runAsNonRoot=true), seccompProfile (pod or container "app" must set securityContext.seccompProfile.type to "RuntimeDefault" or "Localhost")
OK: Task7/insecure-manifests/02-hostpath-pod.yaml was rejected

Testing insecure manifest: Task7/insecure-manifests/03-root-user-pod.yaml
Error from server (Forbidden): error when creating "Task7/insecure-manifests/03-root-user-pod.yaml": pods "pod-root-user" is forbidden: violates PodSecurity "restricted:latest": allowPrivilegeEscalation != false (container "app" must set securityContext.allowPrivilegeEscalation=false), unrestricted capabilities (container "app" must set securityContext.capabilities.drop=["ALL"]), runAsNonRoot != true (pod or container "app" must set securityContext.runAsNonRoot=true), runAsUser=0 (container "app" must not set runAsUser=0), seccompProfile (pod or container "app" must set securityContext.seccompProfile.type to "RuntimeDefault" or "Localhost")
OK: Task7/insecure-manifests/03-root-user-pod.yaml was rejected

== Secure manifests should be accepted ==
pod/secure-no-privileged unchanged
pod/secure-no-hostpath configured
pod/secure-non-root-user unchanged

== Current pods in audit-zone ==
NAME                   READY   STATUS    RESTARTS      AGE
secure-no-hostpath     1/1     Running   1 (51m ago)   111m
secure-no-privileged   1/1     Running   1 (51m ago)   111m
secure-non-root-user   1/1     Running   1 (51m ago)   111m

Admission verification completed successfully
```

```bash
aleksei@aleksei-pc:/data/dev/projects/education/yandex_architecture/architecture-pro-propdevelopment-sprint-5$ ./Task7/verify/validate-security.sh 
== PodSecurity labels ==
{
  "kubernetes.io/metadata.name": "audit-zone",
  "pod-security.kubernetes.io/audit": "restricted",
  "pod-security.kubernetes.io/audit-version": "latest",
  "pod-security.kubernetes.io/enforce": "restricted",
  "pod-security.kubernetes.io/enforce-version": "latest",
  "pod-security.kubernetes.io/warn": "restricted",
  "pod-security.kubernetes.io/warn-version": "latest"
}

== Gatekeeper pods ==
NAME                                             READY   STATUS    RESTARTS       AGE
gatekeeper-audit-65d4b5c787-t2zr9                1/1     Running   2 (103m ago)   103m
gatekeeper-controller-manager-77bdfb48d4-cj4f9   1/1     Running   0              103m
gatekeeper-controller-manager-77bdfb48d4-fmczz   1/1     Running   0              103m
gatekeeper-controller-manager-77bdfb48d4-fpw6c   1/1     Running   0              103m

== ConstraintTemplates ==
NAME                         AGE
k8sdisallowhostpath          4m54s
k8sdisallowprivileged        4m54s
k8srequiredsecuritycontext   4m54s

== Constraints ==
NAME                                                                      ENFORCEMENT-ACTION   TOTAL-VIOLATIONS
k8sdisallowhostpath.constraints.gatekeeper.sh/disallow-hostpath-volumes   deny                 0

NAME                                                                             ENFORCEMENT-ACTION   TOTAL-VIOLATIONS
k8sdisallowprivileged.constraints.gatekeeper.sh/disallow-privileged-containers   deny                 0

NAME                                                                                        ENFORCEMENT-ACTION   TOTAL-VIOLATIONS
k8srequiredsecuritycontext.constraints.gatekeeper.sh/require-non-root-and-readonly-rootfs   deny                 0

== Gatekeeper constraint details ==
Name:         disallow-privileged-containers
Namespace:    
Labels:       <none>
Annotations:  <none>
API Version:  constraints.gatekeeper.sh/v1beta1
Kind:         K8sDisallowPrivileged
Metadata:
  Creation Timestamp:  2026-06-23T10:33:25Z
  Generation:          1
  Resource Version:    8369
  UID:                 c7916ed7-d706-4b3c-b562-f30e7587d297
Spec:
  Enforcement Action:  deny
  Match:
    Kinds:
      API Groups:
        
      Kinds:
        Pod
    Namespaces:
      audit-zone
Status:
  Audit Timestamp:  2026-06-23T10:37:35Z
  By Pod:
    Constraint UID:  c7916ed7-d706-4b3c-b562-f30e7587d297
    Enforced:        true
    Enforcement Points Status:
      Enforcement Point:    vap.k8s.io
      Message:              K8sNativeValidation engine is missing
      Observed Generation:  1
      State:                error
    Id:                     gatekeeper-audit-65d4b5c787-t2zr9
    Observed Generation:    1
    Operations:
      audit
      generate
      mutation-status
      status
    Constraint UID:       c7916ed7-d706-4b3c-b562-f30e7587d297
    Enforced:             true
    Id:                   gatekeeper-controller-manager-77bdfb48d4-cj4f9
    Observed Generation:  1
    Operations:
      mutation-webhook
      webhook
    Constraint UID:       c7916ed7-d706-4b3c-b562-f30e7587d297
    Enforced:             true
    Id:                   gatekeeper-controller-manager-77bdfb48d4-fmczz
    Observed Generation:  1
    Operations:
      mutation-webhook
      webhook
    Constraint UID:       c7916ed7-d706-4b3c-b562-f30e7587d297
    Enforced:             true
    Id:                   gatekeeper-controller-manager-77bdfb48d4-fpw6c
    Observed Generation:  1
    Operations:
      mutation-webhook
      webhook
  Total Violations:  0
Events:              <none>
Name:         disallow-hostpath-volumes
Namespace:    
Labels:       <none>
Annotations:  <none>
API Version:  constraints.gatekeeper.sh/v1beta1
Kind:         K8sDisallowHostPath
Metadata:
  Creation Timestamp:  2026-06-23T10:33:25Z
  Generation:          1
  Resource Version:    8367
  UID:                 8513ecf9-f575-4db8-a677-cb5dafa68676
Spec:
  Enforcement Action:  deny
  Match:
    Kinds:
      API Groups:
        
      Kinds:
        Pod
    Namespaces:
      audit-zone
Status:
  Audit Timestamp:  2026-06-23T10:37:35Z
  By Pod:
    Constraint UID:  8513ecf9-f575-4db8-a677-cb5dafa68676
    Enforced:        true
    Enforcement Points Status:
      Enforcement Point:    vap.k8s.io
      Message:              K8sNativeValidation engine is missing
      Observed Generation:  1
      State:                error
    Id:                     gatekeeper-audit-65d4b5c787-t2zr9
    Observed Generation:    1
    Operations:
      audit
      generate
      mutation-status
      status
    Constraint UID:       8513ecf9-f575-4db8-a677-cb5dafa68676
    Enforced:             true
    Id:                   gatekeeper-controller-manager-77bdfb48d4-cj4f9
    Observed Generation:  1
    Operations:
      mutation-webhook
      webhook
    Constraint UID:       8513ecf9-f575-4db8-a677-cb5dafa68676
    Enforced:             true
    Id:                   gatekeeper-controller-manager-77bdfb48d4-fmczz
    Observed Generation:  1
    Operations:
      mutation-webhook
      webhook
    Constraint UID:       8513ecf9-f575-4db8-a677-cb5dafa68676
    Enforced:             true
    Id:                   gatekeeper-controller-manager-77bdfb48d4-fpw6c
    Observed Generation:  1
    Operations:
      mutation-webhook
      webhook
  Total Violations:  0
Events:              <none>
Name:         require-non-root-and-readonly-rootfs
Namespace:    
Labels:       <none>
Annotations:  <none>
API Version:  constraints.gatekeeper.sh/v1beta1
Kind:         K8sRequiredSecurityContext
Metadata:
  Creation Timestamp:  2026-06-23T10:33:26Z
  Generation:          1
  Resource Version:    8368
  UID:                 7d50c3d4-efea-4b43-b59f-72419f685914
Spec:
  Enforcement Action:  deny
  Match:
    Kinds:
      API Groups:
        
      Kinds:
        Pod
    Namespaces:
      audit-zone
Status:
  Audit Timestamp:  2026-06-23T10:37:35Z
  By Pod:
    Constraint UID:  7d50c3d4-efea-4b43-b59f-72419f685914
    Enforced:        true
    Enforcement Points Status:
      Enforcement Point:    vap.k8s.io
      Message:              K8sNativeValidation engine is missing
      Observed Generation:  1
      State:                error
    Id:                     gatekeeper-audit-65d4b5c787-t2zr9
    Observed Generation:    1
    Operations:
      audit
      generate
      mutation-status
      status
    Constraint UID:       7d50c3d4-efea-4b43-b59f-72419f685914
    Enforced:             true
    Id:                   gatekeeper-controller-manager-77bdfb48d4-cj4f9
    Observed Generation:  1
    Operations:
      mutation-webhook
      webhook
    Constraint UID:       7d50c3d4-efea-4b43-b59f-72419f685914
    Enforced:             true
    Id:                   gatekeeper-controller-manager-77bdfb48d4-fmczz
    Observed Generation:  1
    Operations:
      mutation-webhook
      webhook
    Constraint UID:       7d50c3d4-efea-4b43-b59f-72419f685914
    Enforced:             true
    Id:                   gatekeeper-controller-manager-77bdfb48d4-fpw6c
    Observed Generation:  1
    Operations:
      mutation-webhook
      webhook
  Total Violations:  0
Events:              <none>

== Secure pods ==
NAME                   READY   STATUS    RESTARTS      AGE    IP            NODE       NOMINATED NODE   READINESS GATES
secure-no-hostpath     1/1     Running   1 (51m ago)   111m   10.244.0.10   minikube   <none>           <none>
secure-no-privileged   1/1     Running   1 (52m ago)   112m   10.244.0.9    minikube   <none>           <none>
secure-non-root-user   1/1     Running   1 (51m ago)   111m   10.244.0.11   minikube   <none>           <none>
```