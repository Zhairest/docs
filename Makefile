.PHONY: setup dev publish

setup:
	python3 -m venv .venv
	.venv/bin/python -m pip install -r requirements.txt

dev:
	@test -x .venv/bin/mkdocs || (echo '请先运行 make setup' && exit 1)
	.venv/bin/mkdocs serve -a 127.0.0.1:8000 --open

publish:
	@bash scripts/publish.sh
