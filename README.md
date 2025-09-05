# Python Lab Template

A production-oriented starter configuration for Python projects.
This repository provides a ready-to-use base environment for new projects with essential developer tools.

## 📦 What’s Included
- **Poetry** — dependency and virtual environment management (`.venv` in project root)
- **pyenv** — Python version control (3.13)
- **pre-commit** — hooks for code quality (Ruff, MyPy, Pytest)
- **Ruff** — linter and formatter
- **MyPy** — strict static typing
- **Pytest + pytest-cov** — testing with coverage
- **Typer + Rich** — CLI framework with rich output
- **pydantic-settings** — environment-based configuration via `.env`
- **Logging** — standard `dictConfig` to stdout
- **Makefile** — shortcuts for common tasks (`install`, `lint`, `type`, `test`, `run`, `clean`)
- **Dockerfile** — multi-stage build with two configurations: Dev image (with pytest, Ruff, MyPy) and Prod image (only main dependencies)
- **docker-compose.yml** — services wired to use dev or prod images
- **CI (GitHub Actions)** — automated linting, typing, and tests on every push/PR

## 🎯 Purpose
This setup serves as a clean, minimal template with all the basics needed for stable, secure, and reproducible Python development. Ideal for learning, bootstrapping new applications, and practicing production-level workflows.

## 🔧 Rename After Cloning
If you create a new project from this template, update package and distribution names.
1. Open `rename_project.sh` and set `NEW_NAME="<new_pkg_name>"`,
    Run in termianl
        `chmod +x rename_project.sh`
    `   ./rename_project.sh`.
2. Files to update:
   - `src/python_lab/` → `src/<new_pkg_name>/`
   - `pyproject.toml`:
        ```
        [project]
        name = "<new-dist-name>"
        packages = [{ include = "<new_pkg_name>", from = "src" }]

        [project.scripts]
        "<new-dist-name>" = "<new_pkg_name>.cli:app"
        ```
   - `Makefile`: change `poetry run python-lab hello` → `poetry run <new-dist-name> hello`
   - `docker-compose.yml`:
        `image: <new-dist-name>:prod`
        `image: <new-dist-name>:dev`
   - `.env.example`
        `APP_NAME=<new_pkg_name>`

3. Check after rename: run
`rm -rf .venv`
`poetry env use 3.13`
`poetry install`
`poetry run pytest -q`
`poetry run <new-dist-name> --help`.

## ⚡ Quick Usage
- Install dependencies: `poetry install`
- Activate virtualenv shell: `poetry shell`
- Run CLI: `poetry run <package_name> hello`
- Run tests: `poetry run pytest`
- Lint and type-check: `poetry run ruff check` and `poetry run mypy src`
- Enable pre-commit hooks: `pre-commit install`
- Run hooks manually: `pre-commit run --all-files`
- Disable hooks: `pre-commit uninstall`

## 🚀 Quick Start (Docker)
This project supports Docker & Docker Compose for local development and production.
👉 See [docs/DOCKER_SETUP.md](docs/DOCKER_SETUP.md) for full instructions.
