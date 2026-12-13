#!/usr/bin/env bash
# usage: ./scripts/new.sh <name>     e.g. ./scripts/new.sh word2vec
set -euo pipefail

raw="${1:?usage: ./scripts/new.sh <name>}"
name="${raw//-/_}"   # folders are python packages, so no hyphens
root="$(cd "$(dirname "$0")/.." && pwd)"
dest="$root/$name"

if [ -e "$dest" ]; then
  echo "$name already exists" >&2
  exit 1
fi

cp -r "$root/_template" "$dest"
sed -i.bak "s/{{name}}/$name/g" "$dest/README.md" && rm "$dest/README.md.bak"
mkdir -p "$dest/results"

echo "made $name/ (code goes right in there, tests in $name/tests/)"
echo "don't forget to add a row to the main README"