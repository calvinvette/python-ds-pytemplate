#!/usr/bin/env bash
set -e

if ! /usr/local/bin/uv run nbstripout --version >/dev/null 2>&1; then
  echo "nbstripout not found. Install with: uv sync --dev"
  exit 1
fi

/usr/local/bin/uv run git config filter.nbstripout.clean "nbstripout --strip-output"
/usr/local/bin/uv run git config filter.nbstripout.smudge "cat"
/usr/local/bin/uv run git config filter.nbstripout.required true
