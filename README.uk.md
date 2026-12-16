# database-query-optimizer

[English](README.md) · [Українська](README.uk.md)

Евристичний радник індексів PostgreSQL (порядок колонок ESR, GIN trigram/JSONB, виявлення антипатернів) та аналізатор планів `EXPLAIN (FORMAT JSON)` на **FastAPI**.

---

## Швидкий старт

```bash
pip install -r requirements.txt
uvicorn db_opt.api:app --host 0.0.0.0 --port 8000
```

### Docker Compose

```bash
docker compose up --build
```

## Тестування та лінтинг

```bash
pip install -r requirements.txt pytest ruff httpx
ruff check .
pytest -v tests/
```

## Ліцензія

[MIT](LICENSE)
