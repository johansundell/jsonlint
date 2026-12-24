# This Source Code Form is subject to the terms of the Mozilla Public
# License, version 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at http://mozilla.org/MPL/2.0/.

GHACCOUNT := johansundell
NAME := jsonlint
VERSION := v1.0.5

build:
	go build -ldflags "-X main.Version=$(VERSION)"

compile:
	@rm -rf build/
	@gox -ldflags "-X main.Version=$(VERSION)" \
	-osarch="darwin/amd64" \
	-osarch="linux/amd64" \
	-os="windows" \
	-output "build/{{.Dir}}_$(VERSION)_{{.OS}}_{{.Arch}}/$(NAME)" \
	./...

install:
	go install -ldflags "-X main.Version=$(VERSION)"

deps:
	go install github.com/c4milo/github-release@latest
	go install github.com/mitchellh/gox@latest

dist: compile
	$(eval FILES := $(shell ls build))
	@rm -rf dist && mkdir dist
	@for f in $(FILES); do \
		(cd $(shell pwd)/build/$$f && tar -cvzf ../../dist/$$f.tar.gz *); \
		(cd $(shell pwd)/dist && shasum -a 512 $$f.tar.gz > $$f.sha512); \
		echo $$f; \
	done

release: dist
	@latest_tag=$$(git describe --tags `git rev-list --tags --max-count=1`); \
	comparison="$$latest_tag..HEAD"; \
	if [ -z "$$latest_tag" ]; then comparison=""; fi; \
	changelog=$$(git log $$comparison --oneline --no-merges); \
	github-release $(GHACCOUNT)/$(NAME) $(VERSION) "$$(git rev-parse --abbrev-ref HEAD)" "**Changelog**<br/>$$changelog" 'dist/*' && \
	git pull

# Bumps VERSION, runs the tests, commits and pushes to the default branch, and
# runs make release. Usage:
# make bump-release [BUMP=patch|minor|major|vX.Y.Z] [DRY_RUN=1]
bump-release:
	@DRY_RUN=$(DRY_RUN) ./scripts/bump-release.sh $(BUMP)

.PHONY: build compile install deps dist release bump-release
