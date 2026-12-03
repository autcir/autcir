#!/usr/bin/env bash
set -euo pipefail

renderer=$1
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
owner=$INPUT_GITHUB_USER_NAME
created_at=$(gh api "users/$owner" --jq .created_at)
first_year=${created_at:0:4}
current_year=$(date -u +%Y)
[[ $first_year =~ ^20[0-9]{2}$ && $first_year -le $current_year ]]

mkdir -p dist/history
printf '# Contribution history\n\nOne calendar per year, from account creation to today.\n' > dist/history/README.md
for ((year = current_year; year >= first_year; year--)); do
  light="$year.svg"
  dark="$year-dark.svg"
  SNAKE_YEAR=$year INPUT_OUTPUTS="$(printf 'dist/history/%s\ndist/history/%s?palette=github-dark' "$light" "$dark")" \
    node --require "$script_dir/snake-year.cjs" "$renderer"
  test -s "dist/history/$light" && test -s "dist/history/$dark" || exit 1
  cat >> dist/history/README.md <<END

## $year

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="$dark">
  <img alt="Contribution snake for $year" src="$light">
</picture>
END
done
