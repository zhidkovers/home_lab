# Self-hosted Home Lab

Единая инфраструктура для командной работы на выделенном сервере Arch Linux. Все сервисы изолированы в Docker Compose по отдельным стекам, объединены внешней сетью proxy и закрыты внутренним TLS через Caddy.

## Сервисы

- `auth.home.arpa` — [Authentik](https://hub.docker.com/r/authentik/server/) (SSO / OIDC, PostgreSQL, Redis)
- `s3.home.arpa` — [SeaweedFS](https://hub.docker.com/r/chrislusf/seaweedfs/) (S3 API, данные на HDD)
- `git.home.arpa` — [Gitea](https://hub.docker.com/r/gitea/gitea/) (PostgreSQL, SSH на порту 2222)
- `wiki.home.arpa` — [Outline](https://hub.docker.com/r/outlinewiki/outline/) (PostgreSQL, Redis, вложения в S3)
- `plane.home.arpa` — [Plane Community Edition](https://hub.docker.com/u/makeplane/) (PostgreSQL, Redis, RabbitMQ)
- `drive.home.arpa` — [Nextcloud](https://hub.docker.com/_/nextcloud/) (PostgreSQL, Redis, файлы на HDD)
- `collabora.home.arpa` — [Collabora Online CODE](https://hub.docker.com/r/collabora/code/) (WOPI, формат ODF)
- `stoat.home.arpa` — [Stoat](https://github.com/stoatchat/self-hosted/) (чат, прокси через порт 8880; образы в GHCR)
- `grafana.home.arpa` — [Grafana](https://hub.docker.com/r/grafana/grafana/) ([Prometheus](https://hub.docker.com/r/prom/prometheus/), [node_exporter](https://hub.docker.com/r/prom/node-exporter/), cAdvisor, [Loki](https://hub.docker.com/r/grafana/loki/), [Alloy](https://hub.docker.com/r/grafana/alloy/))


## Хранение и бэкапы

- SSD: ОС, Docker, PostgreSQL, Redis, RabbitMQ, Prometheus, Loki.
- HDD: SeaweedFS, Nextcloud, дампы БД и репозиторий restic.
- Ночной бэкап: backup.sh по таймеру lab-backup.timer в 03:30 с проверкой восстановления (restic check, restic restore, gzip -t).
