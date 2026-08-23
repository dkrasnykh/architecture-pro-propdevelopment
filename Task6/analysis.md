# Отчёт по результатам анализа Kubernetes Audit Log

## Подозрительные события

1. Доступ к секретам:
    - Кто: system:serviceaccount:secure-ops:monitoring
    - Где: namespace: kube-system, secrets: bootstrap-token-4m46l9
    - Почему подозрительно: аккаунт monitoring (пользовательского namespace secure-ops) запрашивает доступ к secrets системного namespace kube-system

2. Привилегированные поды:
    - Кто: minikube-user
    - Комментарий: создан privileged-pod (namespace: secure-ops) с "securityContext": {"privileged": true}

3. Использование kubectl exec в чужом поде:
    - Кто: minikube-user
    - Что делал: exec?command=cat (выполнял команду cat) в поде coredns-7d764666f9-qxswd

4. Создание RoleBinding с правами cluster-admin:
    - Кто: minikube-user
    - К чему привело: monitoring (namespace: secure-ops) получил привязку к ClusterRole cluster-admin

5. Удаление audit-policy.yaml:
    - Кто: admin (namespace: kube-system, resource: configmaps)
    - Возможные последствия: респонс 403. При успехе перестали бы логироваться действия. 

## Вывод
Ограничить создание RoleBinding на cluster-admin и выполнение pods/exec в системных namespace. Ограничить (или полностью запретить) создание контейнеров с "securityContext": {"privileged": true}.<br>
### Что можно считать компрометацией кластера
Успешная связка serviceaccount с ClusterRole (с правами cluster-admin), успешное создание контейнеров с "securityContext": {"privileged": true}.<br>
### Какие ошибки допускает политика RBAC
minikube-user создаёт privileged-pod, RoleBinding (с правами cluster-admin) на ClusterRole. Выполняет kubectl exec в системном namespace kube-system.