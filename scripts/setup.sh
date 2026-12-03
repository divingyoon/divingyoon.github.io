#!/usr/bin/env bash
# 처음 한 번: sudo 없이 Ruby 와 Jekyll(github-pages 묶음)을 ../.tools 에 설치한다. 10분쯤 걸린다.
set -euo pipefail
source "$(dirname "$0")/env.sh"
mkdir -p "$TOOLS"
if [ ! -x "$TOOLS/bin/micromamba" ]; then
  curl -fsSL https://micro.mamba.pm/api/micromamba/linux-64/latest -o "$TOOLS/mm.tar.bz2"
  python3 -c "import tarfile,sys; tarfile.open(sys.argv[1]).extract('bin/micromamba', sys.argv[2])" "$TOOLS/mm.tar.bz2" "$TOOLS"
  rm "$TOOLS/mm.tar.bz2"
fi
[ -d "$TOOLS/env" ] || MAMBA_ROOT_PREFIX="$TOOLS/mamba" "$TOOLS/bin/micromamba" create -y -p "$TOOLS/env" -c conda-forge ruby=3.3 compilers make pkg-config
bundle install
