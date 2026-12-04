#!/bin/sh
set -e
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
BINARIES_DIR="${BINARIES_DIR:-$1}"
MODEL="${OS_MODEL_FILE:-$ROOT/model/model.gguf}"
if [ ! -f "$MODEL" ]; then
	echo "ERREUR: modele introuvable: $MODEL" >&2
	exit 1
fi
cp -f "$MODEL" "$BINARIES_DIR/model.gguf"
export BINARIES_DIR
exec support/scripts/genimage.sh -c "$ROOT/board/os/genimage.cfg"
