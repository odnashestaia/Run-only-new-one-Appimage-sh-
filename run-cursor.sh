#!/bin/sh
set -eu

dir="/home/odna/.app"
pattern="Cursor-*-x86_64.AppImage"

latest="$(
  /usr/bin/find "$dir" -maxdepth 1 -type f -name "$pattern" -printf '%T@ %p\n' 2>/dev/null \
    | /usr/bin/sort -nr \
    | /usr/bin/head -n 1 \
    | /usr/bin/cut -d' ' -f2-
)"

if [ -z "${latest:-}" ]; then
  echo "No files matched: $dir/$pattern" >&2
  exit 1
fi
echo "Running latest Cursor AppImage: $latest" >&2
exec "$latest" "$@"
