#!/bin/sh
# Write the lexer a token declaration describes, as an Idyll module.
#
#   scripts/generate.sh DECLARATION OUTPUT
#
# DECLARATION is a file holding the declaration, written as Scythe reads it
# (see the README); OUTPUT is the `.idl` module to write, which is then
# formatted. Check the output in, and run this again whenever the
# declaration changes.

set -eu

if [ "$#" -ne 2 ]; then
    echo "usage: $0 DECLARATION OUTPUT" >&2
    exit 2
fi

root="$(cd "$(dirname "$0")/.." && pwd)"
case "$1" in /*) from="$1" ;; *) from="$PWD/$1" ;; esac
case "$2" in /*) to="$2" ;; *) to="$PWD/$2" ;; esac

idyll="${IDYLL:-idyll}"
(cd "$root/scripts/Generate" && "$idyll" run -- "$from" "$to")
"$idyll" fmt "$to" >/dev/null 2>&1 || true
