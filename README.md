# database-query-optimizer

[English](README.md) · [Українська](README.uk.md)

[![CI](https://github.com/txltedxgod/database-query-optimizer/actions/workflows/ci.yml/badge.svg)](https://github.com/txltedxgod/database-query-optimizer/actions/workflows/ci.yml)
![License: MIT](https://img.shields.io/badge/License-MIT-3DA639.svg)

Heuristic PostgreSQL index advisor (ESR column ordering, GIN trigram/JSONB suggestions, SQL anti-pattern checks) and `EXPLAIN (FORMAT JSON)` bottleneck analyzer over **FastAPI**.

## Highlights

- **Focused Python codebase** — structured around `.ruff_cache/ (0.17.5, CACHEDIR.TAG)`.
- **Automated verification** — includes local checks and GitHub Actions CI.
- **HTTP API** — exposes `4` documented route(s) including `GET /health`.

---

## Architecture

```mermaid
flowchart LR
    CLI[Client / HTTP] --> API[FastAPI / App Entrypoint]
    API --> SVC[Core Logic & Storage]
```

## Project layout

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

## Quick start

```bash
pip install -r requirements.txt
uvicorn db_opt.api:app --host 0.0.0.0 --port 8000
```

### Docker Compose

```bash
docker compose up --build
```

## API endpoints

- `GET /health`
- `POST /api/v1/analyze`
- `POST /api/v1/analyze/batch`
- `POST /api/v1/explain`

## Testing

```bash
ruff check .
pytest -v tests/
```

## License

[MIT](LICENSE)
