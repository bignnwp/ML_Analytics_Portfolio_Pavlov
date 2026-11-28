.PHONY: help up down generate load dbt-debug dbt-build dbt-test all clean

help:
	@echo "Targets: up down generate load dbt-debug dbt-build dbt-test all clean"

up:
	docker compose up -d --wait

down:
	docker compose down

generate:
	python scripts/generate_data.py

load:
	python scripts/load_data.py

dbt-debug:
	dbt debug --project-dir . --profiles-dir profiles

dbt-build:
	dbt build --project-dir . --profiles-dir profiles

dbt-test:
	dbt test --project-dir . --profiles-dir profiles

all: generate up load dbt-build

clean:
	docker compose down -v
	rm -rf target dbt_packages logs
