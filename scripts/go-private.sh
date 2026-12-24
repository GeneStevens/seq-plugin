# Sourced by the scripts that build with Go (not run on its own).
# Go reaches the private GeneStevens modules over git only when GOPRIVATE names
# them; set it here only where Go would otherwise ask the public proxy (a
# player's machine on Go's defaults). An environment that sets GOPRIVATE itself
# (even to empty), or its own GOPROXY (a mirror or module cache), keeps its
# settings: forcing GOPRIVATE there sends Go to git, past the mirror.
if [ -z "${GOPRIVATE+set}" ] && [ -z "$(go env GOPRIVATE 2>/dev/null)" ] &&
  [ "$(go env GOPROXY 2>/dev/null)" = "https://proxy.golang.org,direct" ]; then
  GOPRIVATE='github.com/GeneStevens/*'
  export GOPRIVATE
fi
