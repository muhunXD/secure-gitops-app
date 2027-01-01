IMAGE := secure-gitops-app:dev

.PHONY: test secrets code deps config build image scan

test:
	python -m pytest -q

secrets:
	gitleaks git . --log-opts="HEAD"

code:
	semgrep scan --config p/python --error

deps:
	trivy fs --scanners vuln --severity HIGH,CRITICAL --ignore-unfixed --exit-code 1 .

config:
	trivy config --severity HIGH,CRITICAL --exit-code 1 .

build:
	docker build -t $(IMAGE) .

image: build
	trivy image --severity HIGH,CRITICAL --ignore-unfixed --exit-code 1 $(IMAGE)

scan: secrets code deps config image