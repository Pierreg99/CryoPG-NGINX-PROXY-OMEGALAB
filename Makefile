.PHONY: init up down validate test unit advanced tls
init:
	bash scripts/init-lab.sh
up: init
	docker compose up -d --build --wait
down:
	docker compose -f compose.yaml -f compose.tls.yaml down --remove-orphans
validate:
	docker compose config -q
	docker compose exec -T proxy nginx -t
unit:
	python3 -m unittest discover -s tests -p 'test_*.py'
test:
	bash tests/smoke.sh
advanced:
	bash tests/advanced.sh
tls:
	bash scripts/init-tls.sh
	docker compose -f compose.yaml -f compose.tls.yaml up -d --build --wait --force-recreate proxy
	bash tests/mtls.sh
