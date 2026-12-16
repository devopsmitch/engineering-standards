.PHONY: test lint check clean

SCRIPTS := scripts/generate.sh

test:
	bats test

lint:
	shellcheck $(SCRIPTS)

check: lint test

clean:
	rm -rf dist
