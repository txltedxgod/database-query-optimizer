# database-query-optimizer

[English](README.md) · [Українська](README.uk.md)

[![CI](https://github.com/txltedxgod/database-query-optimizer/actions/workflows/ci.yml/badge.svg)](https://github.com/txltedxgod/database-query-optimizer/actions/workflows/ci.yml)
![License: MIT](https://img.shields.io/badge/License-MIT-3DA639.svg)

Евристичний радник індексів PostgreSQL (порядок колонок ESR, GIN trigram/JSONB, виявлення антипатернів) та аналізатор планів `EXPLAIN (FORMAT JSON)` на **FastAPI**.

## Ключові особливості

- **Чітка структура на Python** — основні компоненти зосереджені в `.ruff_cache/ (0.17.5, CACHEDIR.TAG)`.
- **Автоматична перевірка** — локальні тести та GitHub Actions CI.
- **HTTP API** — надає `4` маршрутів, зокрема `GET /health`.

---

## Архітектура

```mermaid
flowchart LR
    CLI[Клієнт / HTTP] --> API[FastAPI / Точка входу]
    API --> SVC[Основна логіка та сховище]
```

## Структура проєкту

```text
.ruff_cache/ (0.17.5, CACHEDIR.TAG)
CONTRIBUTING.md
Dockerfile
Makefile
SECURITY.md
db_opt/ (__init__.py, advisor.py, api.py)
docker-compose.yml
optimizer/ (advisor_test.py)
pyproject.toml
requirements.txt
tests/ (test_db_opt.py)
```

## Швидкий старт

```bash
pip install -r requirements.txt
uvicorn db_opt.api:app --host 0.0.0.0 --port 8000
```

### Docker Compose

```bash
docker compose up --build
```

## Ендпоїнти API

- `GET /health`
- `POST /api/v1/analyze`
- `POST /api/v1/analyze/batch`
- `POST /api/v1/explain`

## Тестування

```bash
ruff check .
pytest -v tests/
```

## Ліцензія

[MIT](LICENSE)
