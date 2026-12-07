SHELL := /bin/zsh

.PHONY: help check build push status log

help:  ## Show this help
	@grep -E '^[a-z-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-10s %s\n", $$1, $$2}'

check:  ## Dashes gate (must pass before build)
	sh scripts/check-dashes.sh

build: check  ## Build (runs dashes check first) to build/main.pdf
	mkdir -p build
	latexmk -pdf -f -interaction=nonstopmode -output-directory=build main.tex

push: check  ## Push to GitLab first, then GitHub, never origin
	git push gitlab main
	git push github main

status:  ## Git status
	git status -sb

log:  ## Recent commits
	git log --oneline -10
