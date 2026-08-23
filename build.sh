#!/usr/bin/env bash
# Builds the exhibition: one full site per official theme under
# dist/t/<theme>/, plus the hub at dist/. Each leg gets `theme:` and
# `base_path:` appended to the base cherry.exs, builds, and must pass
# `cherry check --strict`.
#
#   CHERRY="cherry" ./build.sh            # a cherry binary on PATH
#   CHERRY="mix run -e ..." not needed — set CHERRY_SRC to a cherry
#   checkout instead and the script drives it via mix.

set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
DIST="$HERE/dist"
THEMES=(default cherrybomb porcelain teletype prism constellation warp erosion vortex halftone isometric sylva tideform cathode kage broadsheet brutalist cinema bento showoff atlas bellows mercury flipdot transit loom topo desktop swiss sketchbook)
# ONLY="a b" rebuilds just those legs in place (no dist wipe) — the
# preview loop while a theme is being worked on.
if [ -n "${ONLY:-}" ]; then read -r -a THEMES <<< "$ONLY"; fi

native() { # path — Git Bash hands the BEAM /c/... paths it cannot read
  if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else echo "$1"; fi
}

run_cherry() { # verb args...
  if [ -n "${CHERRY_SRC:-}" ]; then
    local args=""
    for a in "$@"; do
      case "$a" in
        /*) a="$(native "$a")" ;;
      esac
      args="$args, \"$a\""
    done
    args="${args#, }"
    (cd "$CHERRY_SRC" && mix run --no-start -e "System.halt(Cherry.CLI.run([$args]))")
  else
    "${CHERRY:-cherry}" "$@"
  fi
}

if [ -z "${ONLY:-}" ]; then rm -rf "$DIST"; fi
mkdir -p "$DIST"

for theme in "${THEMES[@]}"; do
  echo "== $theme"
  leg="$DIST/.leg-$theme"
  rm -rf "$leg"
  cp -r "$HERE/site" "$leg"
  python3 - "$leg" "$theme" <<'PY'
import sys
leg, theme = sys.argv[1], sys.argv[2]
p = leg + "/cherry.exs"
s = open(p, encoding="utf-8").read()
close = s.rstrip().rfind("]")
s = s.rstrip()[:close].rstrip().rstrip(",") + f''',
  theme: "{theme}",
  base_path: "t/{theme}"
]
'''
open(p, "w", encoding="utf-8").write(s)
PY
  run_cherry build --source "$leg" --out "$DIST/t/$theme"
  run_cherry check --strict --source "$leg"
  rm -rf "$leg"
done

cp -r "$HERE/hub/." "$DIST/"
echo "== hub + $(ls "$DIST/t" | wc -l) theme trees in dist/"
