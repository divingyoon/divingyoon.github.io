#!/usr/bin/env bash
# 로컬 미리보기: http://127.0.0.1:4000 . 글을 고치면 저장할 때마다 다시 만든다(_config.yml 은 재시작 필요). 끄기: Ctrl+C
set -euo pipefail
source "$(dirname "$0")/env.sh"
[ -d "$TOOLS/env" ] || { echo "도구가 없습니다. 먼저 scripts/setup.sh 를 실행하세요." >&2; exit 1; }
exec bundle exec jekyll serve --host 127.0.0.1 --port "${PORT:-4000}" "$@"
