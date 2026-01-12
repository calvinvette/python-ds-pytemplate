#!/usr/bin/env bash
set -e

if ! command -v nbstripout >/dev/null; then
  echo "nbstripout not found. Install with: pip install nbstripout"
  exit 1
fi

git config filter.nbstripout.clean "nbstripout --strip-output"
git config filter.nbstripout.smudge "cat"
git config filter.nbstripout.required true
