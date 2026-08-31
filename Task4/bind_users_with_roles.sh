#!/bin/bash
echo "Устанавливаем связь между пользователем user1-reader и ролью reader в namespace client"
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: user1-reader-client-bind
  namespace: client
subjects:
  - kind: User
    name: user1-reader
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: Role
  name: reader
  apiGroup: rbac.authorization.k8s.io
EOF

echo "Устанавливаем связь между пользователем user3-developer и ролью developer в namespace client"
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: user3-developer-client-bind
  namespace: client
subjects:
  - kind: User
    name: user3-developer
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: Role
  name: developer
  apiGroup: rbac.authorization.k8s.io
EOF

echo "Устанавливаем связь между пользователем user3-developer и ролью developer в namespace client"
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: user2-admin-client-bind
  namespace: client
subjects:
  - kind: User
    name: user2-admin
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: Role
  name: admin
  apiGroup: rbac.authorization.k8s.io
EOF

echo "Устанавливаем связь между пользователем user4-auditor и ролью auditor"
cat <<EOF | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: user4-auditor-bind
subjects:
  - kind: User
    name: user4-auditor
    apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: auditor
  apiGroup: rbac.authorization.k8s.io
EOF
