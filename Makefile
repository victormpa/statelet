

.PHONY: lint test docs migrate

lint:
	isort statelet tests
	black statelet tests
	flake8 statelet tests

test:
	poetry run pytest tests --cov=statelet --cov-report=term-missing

docs:
	poetry run mkdocs serve

migrate:
	poetry run alembic upgrade head
