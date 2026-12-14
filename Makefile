.PHONY: up down validate test unit
up:
	docker compose up -d --wait
down:
	docker compose down --remove-orphans
validate:
	docker compose config -q
	docker compose exec -T proxy nginx -t
unit:
	python3 -m unittest discover -s tests -p 'test_*.py'
test:
	bash tests/smoke.sh
