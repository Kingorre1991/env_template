# ---------- Stage 1: builder (export → venv → install package) ----------
FROM python:3.13.7-slim AS builder

ARG POETRY_VERSION=2.1.4
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1
WORKDIR /app

# if you need build tools, uncomment:
# RUN apt-get update && apt-get install -y --no-install-recommends build-essential \
#  && rm -rf /var/lib/apt/lists/*

# Poetry only for exporting requirements
RUN pip install --no-cache-dir --upgrade pip setuptools wheel \
    "poetry==2.1.4" "poetry-plugin-export>=1.8.0,<2.0.0"

# copy only what is needed for dependencies to cache better
COPY pyproject.toml poetry.lock* ./

# 1) export prod and dev requirements (without hashes to be compatible with older pip)
RUN poetry export -f requirements.txt --only main --without-hashes -o requirements.txt \
 && poetry export -f requirements.txt --with dev --without-hashes -o requirements-dev.txt

# 2) create venv and install prod deps
RUN python -m venv /opt/venv \
 && /opt/venv/bin/pip install --no-cache-dir -r requirements.txt

# 3) copy project files + README and install the package (without deps, they are already in venv)
COPY src ./src
COPY README.md LICENSE* ./
RUN /opt/venv/bin/pip install --no-cache-dir --no-deps .

# ---------- Stage 2A: production runtime (тільки main) ----------
FROM python:3.13.7-slim AS app

ENV PATH="/opt/venv/bin:$PATH" \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1
WORKDIR /app

# user for safety, no root
RUN useradd -m appuser
USER appuser

# only venv з prod-dеpendencies
COPY --from=builder /opt/venv /opt/venv

# cli with entrypoint and default command args
ENTRYPOINT ["python-lab"]
CMD ["hello", "Docker"]

# ---------- Stage 2B: dev runtime (prod + dev tools) ----------
FROM python:3.13.7-slim AS app-dev

ENV PATH="/opt/venv/bin:$PATH" \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1
WORKDIR /app

RUN useradd -m appuser

# venv з prod-dependencies
COPY --from=builder /opt/venv /opt/venv
# requirements-dev.txt contains prod + dev
COPY --from=builder /app/requirements-dev.txt /tmp/requirements-dev.txt

# install dev tools
USER root
RUN /opt/venv/bin/pip install --no-cache-dir -r /tmp/requirements-dev.txt \
 && rm /tmp/requirements-dev.txt
RUN chown -R appuser:appuser /opt/venv

# for development, bash is more convenient than the cli
ENTRYPOINT ["/bin/bash"]
