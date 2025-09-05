Makefile:

.PHONY: install fmt lint type test clean run

install:
	poetry install

fmt:
	poetry run ruff format
	poetry run ruff check --fix

lint:
	poetry run ruff check

type:
	poetry run mypy src tests

test:
	poetry run pytest

run:
	poetry run python-lab hello

clean:
	rm -rf .venv dist build .pytest_cache .mypy_cache .ruff_cache __pycache__ src/python_lab.egg-info
