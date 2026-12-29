#!/usr/bin/env sh
set -eu
trap 'exit 0' PIPE
printf '| Volume | Mountpoint |\n| --- | --- |\n'
while IFS= read -r vol; do
  [ -z "$vol" ] && continue
  mp=$(docker volume inspect -f '{{.Mountpoint}}' "$vol" 2>/dev/null || printf 'missing')
  printf '| %s | %s |\n' "$vol" "$mp"
done