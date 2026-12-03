.PHONY: install test lint format build clean

PYTHON ?= python

# install the library in editable mode with the development tools
install:
	$(PYTHON) -m pip install -e ".[dev]"

# tests, doctests and coverage
test:
	$(PYTHON) -m pytest --cov=textutils --cov-report=term-missing

# checks only, no file is modified
lint:
	$(PYTHON) -m black --check .
	$(PYTHON) -m ruff check .

# fix the formatting and what ruff can fix
format:
	$(PYTHON) -m black .
	$(PYTHON) -m ruff check --fix .

# build the wheel and the sdist into dist/
build:
	$(PYTHON) -m build

clean:
	rm -rf build/ dist/ *.egg-info .pytest_cache .ruff_cache .coverage htmlcov
