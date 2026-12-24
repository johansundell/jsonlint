[![build](https://github.com/johansundell/jsonlint/actions/workflows/build.yml/badge.svg)](https://github.com/johansundell/jsonlint/actions/workflows/build.yml)
# jsonlint

A small command-line tool that checks that its input is valid JSON and prints it back pretty-printed. Invalid JSON exits with an error.

## Build

You need [Go](https://go.dev/dl/) installed.

```sh
git clone https://github.com/johansundell/jsonlint.git
cd jsonlint
make build
```

This builds a `jsonlint` binary in the current folder, with the version from the `Makefile` built in. Without `make`, run `go build .` instead.

To install it into your Go bin folder (`$(go env GOPATH)/bin`), run `make install`, or install it straight from GitHub:

```sh
go install github.com/johansundell/jsonlint@latest
```

## Usage

```sh
jsonlint -file data.json
cat data.json | jsonlint
```

`-version` prints the version.

## Release builds

`make dist` cross-compiles release archives for macOS, Linux and Windows into `dist/`, and `make release` publishes them to GitHub. Both need the tools installed by `make deps` first.

`make bump-release` makes a whole release: it bumps `VERSION` in the `Makefile`, runs the tests, pushes the version commit to `master` and runs `make release`. It bumps the patch version unless you pass `BUMP=minor`, `BUMP=major` or `BUMP=v1.2.3`, and `DRY_RUN=1` only checks. It also needs `GITHUB_TOKEN`. In Claude Code, `/bump-release` runs it and checks the result.
