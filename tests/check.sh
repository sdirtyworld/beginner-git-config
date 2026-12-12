#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

bash -n "$ROOT_DIR/bin/git-config-export"
"$ROOT_DIR/bin/git-config-export" "$ROOT_DIR/.gitconfig" "$TMP_DIR/out" >/dev/null

CSV="$TMP_DIR/out/git-config.csv"
[[ -s "$CSV" ]]
grep -Fqx 'pull.rebase,"true"' "$CSV"
grep -Fqx 'fetch.prune,"true"' "$CSV"
grep -Fqx 'color.ui,"auto"' "$CSV"
grep -Fqx 'init.defaultBranch,"main"' "$CSV"
grep -Fqx 'alias.st,"status -sb"' "$CSV"

python3 - "$ROOT_DIR/config/profiles.toml" <<'PY'
import sys
import tomllib

with open(sys.argv[1], "rb") as handle:
    data = tomllib.load(handle)

profiles = data.get("profiles", {})
assert "minimal" in profiles
assert "daily" in profiles
assert data["exports"]["default_profile"] in profiles
PY

printf 'checks passed\n'
