#!/usr/bin/env bash
set -ex

"$PYTHON" -c "from scripts.build_babel import compile_mo_release; compile_mo_release()"
"$PYTHON" -m pip install . -vv --no-deps --no-build-isolation --disable-pip-version-check

mkdir -p "$PREFIX/Menu"
cp "$RECIPE_DIR/menu/gaphor.json" "$PREFIX/Menu/gaphor.json"

case "$(uname -s)" in
    Linux)
        cp "$SRC_DIR/data/logos/gaphor-256x256.png" "$PREFIX/Menu/gaphor.png"
        ;;
    Darwin)
        cp "$SRC_DIR/_packaging/macos/gaphor.icns" "$PREFIX/Menu/gaphor.icns"
        ;;
    *)
        printf 'Unsupported Unix platform: %s\n' "$(uname -s)" >&2
        exit 1
        ;;
esac
