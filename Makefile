TAG ?= latest
export IMAGE ?= conao3/po4a:$(TAG)

.PHONY: build test check push

build: Dockerfile
	docker build --tag "$$IMAGE" .

test:
	bash tests/smoke.sh "$$IMAGE"

check: build
	$(MAKE) test

push: build
	docker push "$$IMAGE"
