#!/bin/sh
set -eu

repo=Thurbeen/thurbox
out=${1:-live.json}

version=$(gh api "repos/$repo/releases/latest" --jq .tag_name)
stars=$(gh api "repos/$repo" --jq .stargazers_count)

jq -n --arg version "$version" --argjson stars "$stars" '{version: $version, stars: $stars}' > "$out"
cat "$out"
