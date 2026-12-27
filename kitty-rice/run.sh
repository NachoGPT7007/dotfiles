#!/bin/sh
set -eu
RICE_KITTY_DIR=$(CDPATH= cd -P -- "$(dirname -- "$0")" && pwd)
export RICE_KITTY_DIR
exec kitty --config "$RICE_KITTY_DIR/kitty.conf" "$@"
