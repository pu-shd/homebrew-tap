UV = uv run --locked
.PHONY: check

check:
	ruby -c Formula/sjobs.rb
	$(UV) ruff check tests
	$(UV) ruff format --check tests
	$(UV) mypy tests
	$(UV) pytest -q -ra tests
