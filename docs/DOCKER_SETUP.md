# 🚀 Quick Start (Docker + Compose)

## 1) Clone the repository
git clone <URL_of_your_repository>   # clone the repo
cd <project_folder>                  # move into project folder

## 2) Create `.env`
cp .env.example .env                 # create working .env from example

## 3) Dockerfile (summary)
- builder → poetry export, creates /opt/venv with prod dependencies, installs the package
- app (prod) → copies /opt/venv, runs ENTRYPOINT ["python_lab"]
- app-dev (dev) → copies /opt/venv, adds pytest/ruff/mypy/pre-commit, runs bash

---

# 🧱 Build images (Compose)
docker compose build                 # build all services (app, app-dev, db)
docker compose build app             # build only prod
docker compose build app-dev         # build only dev

---

# ▶️ Start services

## Option A — full stack (app + db)
docker compose up -d                 # start in background
docker compose ps                    # check status

## Option B — database only
docker compose up -d db              # start only Postgres

---

# 🧪 Dev cycle
docker compose run --rm app-dev      # enter dev container
pip install -e .                     # first time: enable editable mode
pytest -q                            # run tests
ruff check --fix                     # lint
mypy src                             # type check
pre-commit run --all-files           # run pre-commit hooks

# one-liner without entering shell
docker compose run --rm app-dev -lc "pip install -e . && pytest -q && ruff check && mypy src"

---

# 🐳 Alternative without Compose
docker build -t python-lab:prod --target app .         # build prod image
docker run --rm python-lab:prod                        # run CLI (hello Docker)

docker build -t python-lab:dev --target app-dev .      # build dev image
docker run --rm -it -v "$PWD:/app" pythonlab:dev -lc "pip install -e . && pytest -q && ruff check && mypy src"
