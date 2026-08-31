#!/bin/bash

CERTS_DIR="./certs"
mkdir -p "$CERTS_DIR"

processing() {
      local USERNAME=$1

      echo "Создание пользователя: $USERNAME"

      # генерация приватного ключа
      openssl genrsa -out "${CERTS_DIR}/${USERNAME}.key" 2048

      # создание CSR (Certificate Signing Request)
      openssl req -new \
          -key "${CERTS_DIR}/${USERNAME}.key" \
          -out "${CERTS_DIR}/${USERNAME}.csr"

      # кодирование CSR в base64
      CSR_BASE64=$(cat "${CERTS_DIR}/${USERNAME}.csr" | base64 | tr -d '\n')

      # 4. Создание CertificateSigningRequest в Kubernetes
      apiVersion: certificates.k8s.io/v1
      kind: CertificateSigningRequest
      metadata:
        name: ${USERNAME}-csr
      spec:
        request: ${CSR_BASE64}
        signerName: kubernetes.io/kube-apiserver-client
        usages:
          - client auth
      EOF

      # одобрение CSR
      kubectl certificate approve "${USERNAME}-csr"

      # получение подписанного сертификата
      kubectl get csr "${USERNAME}-csr" -o jsonpath='{.status.certificate}' | base64 -d > "${CERTS_DIR}/${USERNAME}.crt"

      # настройка kubeconfig для пользователя
      kubectl config set-credentials "${USERNAME}" \
          --client-certificate="${CERTS_DIR}/${USERNAME}.crt" \
          --client-key="${CERTS_DIR}/${USERNAME}.key"

      echo "Пользователь $USERNAME создан."
      echo ""
}

# менеджер
processing "user1-reader"
# релизный инженер
processing "user2-admin"
# разработчик
processing "user3-developer"
# специалист по ИБ
processing "user4-auditor"