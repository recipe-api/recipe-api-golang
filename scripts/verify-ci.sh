#!/usr/bin/env bash
# engineering-standard v1: local and CI verification
set -euo pipefail
cd "$(dirname "$0")/.."

go mod verify
go build -mod=readonly ./pkg/...
if [[ -n "$(git ls-files 'pkg/*_test.go')" ]]; then
  go test -mod=readonly ./pkg/...
fi
# Each example is an independent executable. Compile with no network calls to the API.
for example in scripts/*.go; do
  go build -mod=readonly -o /dev/null "$example"
done
git diff --exit-code -- go.mod go.sum
