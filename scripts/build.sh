#!/usr/bin/env bash
# 사이트를 _site/ 로 만든다(GitHub Pages 는 push 하면 알아서 만들므로 확인용).
set -euo pipefail
source "$(dirname "$0")/env.sh"
[ -d "$TOOLS/env" ] || { echo "도구가 없습니다. 먼저 scripts/setup.sh 를 실행하세요." >&2; exit 1; }
JEKYLL_ENV=production exec bundle exec jekyll build "$@"
