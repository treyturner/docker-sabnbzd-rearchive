#!/usr/bin/env bash
set -euo pipefail
docker run --rm --network none --entrypoint /bin/sh "$1" -ec '
  cd /tmp
  echo "round trip" > input
  /usr/local/bin/rar a archive.rar input
  /usr/local/bin/rar t archive.rar
  mkdir out
  unrar x archive.rar out/
  cmp input out/input
'
