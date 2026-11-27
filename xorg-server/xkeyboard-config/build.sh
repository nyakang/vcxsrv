#!/usr/bin/env bash
set -eu
prefix="$(realpath ../xkbdata)"
if command -v cygpath >/dev/null 2>&1; then
    prefix="$(cygpath -m "$prefix")"
fi
meson setup -Dxorg-rules-copy=true -Dnls=false --prefix="$prefix" builddir
meson compile -C builddir
meson install -C builddir
