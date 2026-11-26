.PHONY: setup test lint check validate-artifacts clean-generated \
	experiments-offline experiments-live

setup:
	uv sync --dev

test:
	uv run pytest

lint:
	uv run ruff check ait tests

check: lint test

validate-artifacts:
	uv run python -m ait.artifacts results

clean-generated:
	rm -f results/derived/*.json results/generated/*.tex

experiments-offline:
	uv run python -m ait.experiments.run_offline --output-root results

experiments-live:
	@echo "Run explicit live plans from configs/live/; no automatic credentialed calls."
