#!/bin/bash
# Создание namespace
kubectl create namespace client --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace tenant --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace accountant --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace analyst --dry-run=client -o yaml | kubectl apply -f -

# Роли которые задаются на namespace: reader, developer, admin

for NAME_SPACE in client tenant accountant analyst; do

#reader
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: reader
  namespace: ${NAME_SPACE}
rules:
  - apiGroups: ["rbac.authorization.k8s.io"]
    resources:
      - pods
      - deployments
      - replicasets
      - statefulsets
      - daemonsets
      - services
      - configmaps
      - ingresses
      - events
      - jobs
      - cronjobs
      - persistentvolumeclaims
    verbs: ["get", "list", "watch"]
EOF

# developer
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: developer
  namespace: ${NAME_SPACE}
rules:
  - apiGroups: ["rbac.authorization.k8s.io"]
    resources:
      - pods
      - pods/log
      - pods/exec
      - deployments
      - replicasets
      - services
      - configmaps
      - jobs
      - persistentvolumeclaims
    verbs: ["get", "list", "watch", "create", "update", "patch", "delete"]
  - apiGroups: ["rbac.authorization.k8s.io"]
    resources:
      - events
    verbs: ["get", "list", "watch"]
EOF

cat <<EOF | kubectl apply -f -
# admin
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: admin
  namespace: ${NAME_SPACE}
rules:
  - apiGroups: ["rbac.authorization.k8s.io"]
    resources:
      - pods
      - pods/log
      - pods/exec
      - deployments
      - replicasets
      - statefulsets
      - daemonsets
      - services
      - configmaps
      - secrets
      - jobs
      - cronjobs
      - ingresses
      - networkpolicies
      - serviceaccounts
      - persistentvolumeclaims
    verbs: ["get", "list", "watch", "create", "update", "patch", "delete"]
  - apiGroups: ["rbac.authorization.k8s.io"]
    resources:
      - roles
      - rolebindings
    verbs: ["get", "list", "watch", "create", "update", "patch", "delete"]
EOF
done

# auditor специалист по ИБ
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: auditor
rules:
  - apiGroups: ["rbac.authorization.k8s.io"]
    resources:
      - pods
      - deployments
      - replicasets
      - statefulsets
      - daemonsets
      - services
      - configmaps
      - secrets
      - ingresses
      - networkpolicies
      - serviceaccounts
      - events
      - persistentvolumes
      - persistentvolumeclaims
      - nodes
    verbs: ["get", "list", "watch"]
  - apiGroups: ["rbac.authorization.k8s.io"]
    resources:
      - roles
      - rolebindings
      - clusterroles
      - clusterrolebindings
    verbs: ["get", "list", "watch"]
  - apiGroups: ["rbac.authorization.k8s.io"]
    resources:
      - podsecuritypolicies
    verbs: ["get", "list", "watch"]
EOF

echo "роли успешно созданы"