#!/usr/bin/env bash
# Updates Casks/xtool.rb and Casks/xtool@beta.rb to the latest xtool releases,
# committing the result if anything changed.

set -euo pipefail

cd "$(dirname "$0")/.."

# Prints "<stable tag> <beta tag>", where beta is the highest version
# across all releases (so beta users move onto stable when it's newer).
read -r STABLE BETA < <(
  gh api --paginate repos/xtool-org/xtool/releases \
    --jq '.[] | select(.draft | not) | "\(.tag_name) \(.prerelease)"' \
  | python3 -c '
import re, sys

def key(tag):
    m = re.fullmatch(r"(\d+)\.(\d+)\.(\d+)(?:-([0-9A-Za-z.-]+))?", tag)
    if not m:
        return None
    core = tuple(map(int, m.groups()[:3]))
    if m[4] is None:
        return (core, 1, ())
    # semver: numeric identifiers sort before alphanumeric ones
    ids = tuple((0, int(p), "") if p.isdigit() else (1, 0, p) for p in m[4].split("."))
    return (core, 0, ids)

releases = [line.split() for line in sys.stdin if line.strip()]
releases = [(key(tag), tag, pre == "true") for tag, pre in releases if key(tag)]
stable = max(r for r in releases if not r[2])
beta = max(releases)
print(stable[1], beta[1])
'
)
[[ -n "${STABLE:-}" && -n "${BETA:-}" ]] || { echo "Failed to find releases" >&2; exit 1; }
echo "stable: $STABLE, beta: $BETA"

CHANGES=()

update_cask() {
  local cask=$1 tag=$2
  local file="Casks/$cask.rb" sha
  sha=$(curl -fsSL "https://github.com/xtool-org/xtool/releases/download/$tag/xtool.app.zip" | shasum -a 256 | cut -d' ' -f1)
  sed -E \
    -e "s/^  version \".*\"/  version \"$tag\"/" \
    -e "s/^  sha256 \".*\"/  sha256 \"$sha\"/" \
    "$file" > "$file.tmp"
  mv "$file.tmp" "$file"
  grep -q "version \"$tag\"" "$file" && grep -q "sha256 \"$sha\"" "$file"
  git diff --quiet "$file" || CHANGES+=("$cask $tag")
}

update_cask xtool "$STABLE"
update_cask xtool@beta "$BETA"

if [[ ${#CHANGES[@]} -eq 0 ]]; then
  echo "Already up to date"
  exit 0
fi

MESSAGE="Update $(printf '%s, ' "${CHANGES[@]}")"
git commit -m "${MESSAGE%, }" -- Casks/xtool.rb Casks/xtool@beta.rb
