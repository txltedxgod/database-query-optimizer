.PHONY: install run test lint clean

install:
	pip install -r requirements.txt

run:
	uvicorn db_opt.api:app --reload --host 0.0.0.0 --port 8000

test:
	pytest -v tests/

lint:
	ruff check .
