set shell := ["bash", "-euo", "pipefail", "-c"]


# Show all available commands
default:
    @just --list


# --- pre-commit ---

# Install all hooks using pre-commit framework
hooks-install:
    uv run pre-commit install

# Update all hook versions
hooks-update:
    uv run pre-commit autoupdate