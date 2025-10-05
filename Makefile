PYTHON = python3
PIP = $(PYTHON) -m PIP
SRC = src/mlops
TESTS = tests 

.PHONY= install lint format test clean run

install
	$(PIP) install -U pip
	$(PIP) install -r requirements.txt

lint
	flake8 $(SRC) $(tests)

format:
	isort $(SRC) $(TESTS)
	black $(SRC) $(TESTS)

test:
	pytest -v --disable-warnings

run:
	$(PYTHON) $(SRC)/main.py

clean:
	find . -type d -name "__pycache__" rm -rf {} +
	rm -rf .pytest_cache .mypy_cache 