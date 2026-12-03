# serve.sh·build.sh·setup.sh 가 같이 쓰는 경로. 사이트 폴더 옆의 ../.tools 에 도구가 있다.
SITE="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TOOLS="$SITE/../.tools"
export PATH="$TOOLS/env/bin:$PATH" BUNDLE_PATH="$TOOLS/bundle" BUNDLE_GEMFILE="$SITE/Gemfile"
cd "$SITE"
