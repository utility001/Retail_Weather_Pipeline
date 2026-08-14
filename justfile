set shell := ["bash", "-euo", "pipefail", "-c"]


# Show all available commands
default:
    @just --list


# --- Environment Bootstrap ----

# Install all project dependencies
install:
    uv sync --all-extras

# setup development environment
setup: install hooks-install
    @printf "\033[32m✓ Development environment ready\033[0m\n"


# ---- Code Quality -----

# Format code
format:
    uv run ruff format src/

# Check format only
format-check:
    uv run ruff format --check src/

# Lint code
lint:
    uv run ruff check --fix src/

# Check lint only
lint-check:
    uv run ruff check src/

# Fix code quality issues
fix_code_quality: lint format


# --- pre-commit ---

# Install all hooks using pre-commit framework
hooks-install:
    uv run pre-commit install

# Run all hooks against all files manually
hooks-run:
    uv run pre-commit run --all-files

# Update all hook versions
hooks-update:
    uv run pre-commit autoupdate