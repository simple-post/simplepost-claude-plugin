#!/usr/bin/env bash
# Run from the repo root. Without --publish this is a local validation only.
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
pkg="$tmp/plugin"
mkdir -p "$pkg/.claude-plugin"
cp .claude-plugin/{plugin.json,icon.png} "$pkg/.claude-plugin/"
cp .mcp.json LICENSE "$pkg/"
if [[ -f SETUP.md ]]; then cp SETUP.md "$pkg/"; fi
# The final README sections describe installation on other clients.
sed '/^## Connect with Kiro/,$d' README.md > "$pkg/README.md"
for folder in skills agents; do
  if [[ -d "$folder" ]]; then
    find "$folder" -type f -name '*.md' -exec sh -c '
      dest=$1
      shift
      for f do
        mkdir -p "$dest/$(dirname "$f")" && cp "$f" "$dest/$f" || exit 1
      done' sh "$pkg" {} +
  fi
done
claude plugin validate --strict --profile directory "$pkg"
[[ ${1:-} == --publish ]] || exit 0
branch=refs/heads/claude-release
git fetch --no-tags origin main
[[ $(git rev-parse FETCH_HEAD) == "$(git rev-parse HEAD)" ]] || { echo "Stale build"; exit 1; }
parent=()
if [[ -n $(git ls-remote --heads origin "$branch") ]]; then
  git fetch --no-tags origin "$branch"
  previous=$(git rev-parse FETCH_HEAD)
  parent=(-p "$previous")
fi
export GIT_INDEX_FILE="$tmp/index"
git --work-tree="$pkg" add -f -A -- .
tree=$(git write-tree)
if [[ -n ${previous:-} && $tree == "$(git rev-parse "$previous^{tree}")" ]]; then
  echo "Claude package unchanged"
  exit 0
fi
commit=$(git commit-tree "$tree" ${parent[@]+"${parent[@]}"} -m "Claude distribution from $(git rev-parse HEAD)")
git push origin "$commit:$branch"
