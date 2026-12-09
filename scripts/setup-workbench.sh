#!/usr/bin/env bash

set -eu -o pipefail

cat <<EOF

  ███╗   ███╗ ██████╗  ██████╗
  ████╗ ████║██╔═══██╗██╔════╝
  ██╔████╔██║██║   ██║██║
  ██║╚██╔╝██║██║   ██║██║
  ██║ ╚═╝ ██║╚██████╔╝╚██████╗
  ╚═╝     ╚═╝ ╚═════╝  ╚═════╝
W • O • R • K • B • E • N • C • H

EOF

mise install
pre-commit install
mani sync --parallel
mani run fork --all --parallel
