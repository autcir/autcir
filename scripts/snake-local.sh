#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
cache="${XDG_CACHE_HOME:-$HOME/.cache}/autcir-snake"
unset GH_TOKEN GITHUB_TOKEN INPUT_GITHUB_TOKEN
renderer_revision=d8f6715049803e982ee5ff501b6b9b7d5deeb09b
profile_remote=https://github.com/autcir/autcir.git

for command in gh git node flock; do
  command -v "$command" >/dev/null || { printf 'Missing command: %s\n' "$command" >&2; exit 1; }
done

mkdir -p "$cache"
exec 9>"$cache/publish.lock"
flock -n 9 || { printf 'A snake refresh is already running.\n'; exit 0; }

run_dir=$(mktemp -d "$cache/run.XXXXXX")
trap 'rm -rf -- "$run_dir"' EXIT
cd "$run_dir"

# Fetch the complete pinned renderer, including the chunks loaded at runtime.
git init --quiet renderer
git -C renderer sparse-checkout set svg-only/dist
git -C renderer fetch --quiet --depth=1 --filter=blob:none https://github.com/Platane/snk.git "$renderer_revision"
git -C renderer checkout --quiet --detach "$renderer_revision"
renderer="$run_dir/renderer/svg-only/dist/index.js"

token=$(gh auth token --hostname github.com --user autcir)
[[ $(GH_TOKEN=$token gh api --hostname github.com user --jq .login) == autcir ]]
export INPUT_GITHUB_USER_NAME=autcir

INPUT_GITHUB_TOKEN=$token \
  INPUT_OUTPUTS=$'dist/github-contribution-grid-snake.svg\ndist/github-contribution-grid-snake-dark.svg?palette=github-dark' \
  node "$renderer"
test -s dist/github-contribution-grid-snake.svg
test -s dist/github-contribution-grid-snake-dark.svg
GH_TOKEN=$token INPUT_GITHUB_TOKEN=$token bash "$script_dir/snake-history.sh" "$renderer"

git clone --quiet --branch output --depth=1 --single-branch "$profile_remote" output
cp -R dist/. output/
git -C output add -- github-contribution-grid-snake.svg github-contribution-grid-snake-dark.svg history
if git -C output diff --cached --quiet; then
  printf 'Contribution snakes are current.\n'
  exit 0
fi

git -C output diff --cached --check
git -C output -c user.name=autcir -c user.email=191095734+autcir@users.noreply.github.com \
  commit --quiet -m "Update contribution snakes [skip ci]"
# A non-fast-forward rejection preserves any concurrent publication.
GH_TOKEN=$token git -C output -c credential.helper= -c 'credential.helper=!gh auth git-credential' \
  push "$profile_remote" HEAD:refs/heads/output
