#!/usr/bin/env bash
# Wrapper to run commands via uv's virtual environment
set -e
exec uv run "$@"
