# ─────────────────────────────────────────────────────────────────────────────
# PyTOON Makefile
# Works with uv-based Python environments
#
# Common tasks:
#   make install     – create venv & install dev deps
#   make lint        – run ruff (check)
#   make fmt         – auto-format using ruff --fix
#   make type        – run mypy
#   make test        – run pytest
#   make build       – build dist/ wheel + sdist
#   make clean       – remove build artifacts
#   make all         – run lint, type, test
# ─────────────────────────────────────────────────────────────────────────────

UV = uv
PYTHON = $(UV) run python
RUFF = $(UV) run ruff
MYPY = $(UV) run mypy
PYTEST = $(UV) run pytest

# ─────────────────────────────────────────────────────────────────────────────
# Environment setup
# ─────────────────────────────────────────────────────────────────────────────

install:
	@echo "📦 Syncing environment with dev dependencies..."
	$(UV) sync --extra dev
	@echo "🎉 Environment ready!"

# ─────────────────────────────────────────────────────────────────────────────
# Quality checks
# ─────────────────────────────────────────────────────────────────────────────

lint:
	@echo "🔍 Running ruff..."
	$(RUFF) check .

fmt:
	@echo "🛠 Auto-formatting with ruff..."
	$(RUFF) check . --fix

type:
	@echo "🔎 Running mypy type checking..."
	$(MYPY) src

test:
	@echo "🧪 Running tests..."
	$(PYTEST) -v .

all: lint type test

# ─────────────────────────────────────────────────────────────────────────────
# Build & Release
# ─────────────────────────────────────────────────────────────────────────────

build:
	@echo "📦 Building wheel & sdist..."
	$(UV) build

publish:
	@echo "🚀 Publishing to PyPI via uv..."
	$(UV) publish

# ─────────────────────────────────────────────────────────────────────────────
# Cleanup
# ─────────────────────────────────────────────────────────────────────────────

clean:
	@echo "🧹 Cleaning build artifacts..."
	rm -rf dist/ build/ *.egg-info .pytest_cache
	@echo "🧹 Cleaning Python cache files..."
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete

clean-venv:
	@echo "🧹 Removing virtual environment..."
	rm -rf .venv

clean-all: clean clean-venv
	@echo "✨ Full project cleanup complete"

# ─────────────────────────────────────────────────────────────────────────────
# Convenience
# ─────────────────────────────────────────────────────────────────────────────

help:
	@echo ""
	@echo "PyTOON Makefile"
	@echo "────────────────────────────────────────"
	@echo "make install       – install deps (via uv)"
	@echo "make lint          – run ruff check"
	@echo "make fmt           – run ruff --fix"
	@echo "make type          – run mypy"
	@echo "make test          – run pytest"
	@echo "make all           – lint + type + test"
	@echo "make build         – build wheel/sdist"
	@echo "make publish       – publish package"
	@echo "make clean         – remove cache & build artifacts"
	@echo "make clean-venv    – remove .venv"
	@echo "make clean-all     – clean everything"
	@echo ""
