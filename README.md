🔹 Развёртывание в Yandex Cloud

# 1. Клонировать репозиторий инфраструктуры
git clone <repo-infra>
cd momo-store-infra

# 2. Настроить доступ к кластеру
export KUBECONFIG=~/.kube/momo-store-config

# 3. Обновить или установить релиз
cd helm/momo-store
helm upgrade --install momo-store . \
  -n momo-store \
  --create-namespace \
  --insecure-skip-tls-verify \
  --wait

🔹 Доступ к приложению
После деплоя приложение доступно по адресу:
http://<STATIC_IP>.nip.io/

📊 Observability
🔹 Стек мониторинга
rometheus
Сбор метрик (CPU, RAM, HTTP-запросы)
http://<IP>.nip.io/metrics
------------------------------------------------
Loki
Агрегация и хранение логов
Внутренний сервис loki:3100
------------------------------------------------
Promtail
Сбор логов с контейнеров
DaemonSet в namespace monitoring
------------------------------------------------
Grafana
Визуализация метрик и логов
http://grafana.<IP>.nip.io
------------------------------------------------

URL:   http://grafana.158.160.230.102.nip.io
Login: admin
Pass:  momo-admin-2024  # ← смените в продакшене!
-------------------------------------------------
🔹 Установка мониторинга 

# В репозитории инфраструктуры:
cd helm/observability

# Установить Loki (логи)
helm install loki grafana/loki \
  --namespace monitoring \
  --values values-loki-simple.yaml \
  --insecure-skip-tls-verify

# Установить Promtail (сбор логов)
helm install promtail grafana/promtail \
  --namespace monitoring \
  --values values-promtail.yaml \
  --insecure-skip-tls-verify

# Prometheus + Grafana уже установлены через kube-prometheus-stack
📁 Структура репозиториев
🔹 momo-store-infra (инфраструктура)

momo-store-infra/
├── helm/
│   ├── momo-store/           # Чарт приложения
│   │   ├── Chart.yaml
│   │   ├── values.yaml       # Конфигурация: ingress, resources, mysql.enabled
│   │   └── templates/        # Шаблоны: deployment, service, ingress
│   └── observability/        # Конфиги для Prometheus/Loki/Grafana
│       ├── values-loki-simple.yaml
│       └── values-promtail.yaml
├── terraform/                # (опционально) IaC для Yandex Cloud
├── ansible/                  # (опционально) настройка нод
└── README.md                 # Документация по инфраструктуре

🔹 Масштабирование
Для увеличения нагрузки:
Увеличьте replicas в values.yaml
Настройте Horizontal Pod Autoscaler (HPA) по CPU/RAM
Для Loki переключите storage.type на s3 и укажите бакеты в Yandex Object Storage
