#!/bin/sh
set -e
TARGET_DIR="$1"
# Tous les pilotes utiles sont compiles dans le noyau : pas besoin des modules.
rm -rf "$TARGET_DIR/lib/modules"
chmod 0755 "$TARGET_DIR/usr/bin/ai-start"
