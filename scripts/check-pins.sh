#!/bin/sh
# The commits in pin.env and the versions in go.mod (which seq-mcp, the test's
# server and the world's packs are built and fetched from) must be the same.
set -eu
cd "$(dirname "$0")/.."
. scripts/pin.env
check() { # module commit
  want=$(printf %s "$2" | cut -c1-12)
  have=$(awk -v m="$1" '$1 == m { print $2 } $1 == "require" && $2 == m { print $3 }' go.mod | head -1 | sed 's/.*-//')
  [ "$want" = "$have" ] || { echo "pins: pin.env has $1 $want, go.mod has ${have:-nothing}" >&2; exit 1; }
}
check "$SEQ_MODULE" "$SEQ_COMMIT"
check "$SEQ_WORLD_MODULE" "$SEQ_WORLD_COMMIT"
echo "pins: ok"
