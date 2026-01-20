import os
import sys

# Ensure the project's `src` directory is on sys.path so tests can import packages
# placed there (e.g. `python_ds`). This mirrors running with PYTHONPATH=src.
ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
SRC = os.path.join(ROOT, "src")
if SRC not in sys.path:
    sys.path.insert(0, SRC)
