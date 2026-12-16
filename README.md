# database-query-optimizer

[English](README.md) · [Українська](README.uk.md)

Heuristic PostgreSQL index advisor (ESR column ordering, GIN trigram/JSONB suggestions, SQL anti-pattern checks) and `EXPLAIN (FORMAT JSON)` bottleneck analyzer over **FastAPI**.

---

## Quick Start

```bash
pip install -r requirements.txt
uvicorn db_opt.api:app --host 0.0.0.0 --port 8000
```

### Docker Compose

```bash
docker compose up --build
```

## Testing & Linting

```bash
pip install -r requirements.txt pytest ruff httpx
ruff check .
pytest -v tests/
```

## License

[MIT](LICENSE)
