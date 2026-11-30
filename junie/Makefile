.PHONY: build

build:
	docker build --build-arg JUNIE_VERSION=$(TAG) -tmorawskim/junie .

.PHONY: build-cr
build-cr:
	docker build -f Dockerfile.cr -tmorawskim/junie-cr .
