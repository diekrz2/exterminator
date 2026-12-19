#!/bin/sh
# Regenerate po/exterminator.pot and merge it into every po/*.po file.
# Run from anywhere: it always works on the project root (where it lives).
set -eu

BUGS_URL="https://github.com/diekrz2/exterminator/issues"

DOMAIN="exterminator"
PY_SRC="src/exterminator.py.in"
DESKTOP_SRC="data/exterminator.desktop.in"
POT="po/$DOMAIN.pot"

cd "$(dirname "$0")"

for tool in xgettext msgmerge msgfmt; do
    command -v "$tool" >/dev/null 2>&1 || {
        echo "error: '$tool' not found (install the 'gettext' package)" >&2
        exit 1
    }
done
for f in "$PY_SRC" "$DESKTOP_SRC" meson.build; do
    [ -f "$f" ] || { echo "error: $f not found" >&2; exit 1; }
done

# version taken from meson.build
VERSION=$(sed -n "s/.*version: *'\([^']*\)'.*/\1/p" meson.build | head -n 1)

TMP=$(mktemp "${TMPDIR:-/tmp}/$DOMAIN.XXXXXX")
trap 'rm -f "$TMP" "$TMP.cmp1" "$TMP.cmp2"' EXIT

# 1. strings from the Python script
xgettext \
    --language=Python \
    --from-code=UTF-8 \
    --keyword=_ \
    --keyword=N_ \
    --package-name="$DOMAIN" \
    --package-version="$VERSION" \
    --msgid-bugs-address="$BUGS_URL" \
    --output="$TMP" \
    "$PY_SRC"

# 2. strings from the .desktop file (Name, GenericName, Comment, Keywords)
xgettext \
    --language=Desktop \
    --from-code=UTF-8 \
    --join-existing \
    --output="$TMP" \
    "$DESKTOP_SRC"

# Replace the .pot only if something besides the creation date changed.
if [ -f "$POT" ]; then
    grep -v '^"POT-Creation-Date:' "$POT" > "$TMP.cmp1"
    grep -v '^"POT-Creation-Date:' "$TMP" > "$TMP.cmp2"
    if cmp -s "$TMP.cmp1" "$TMP.cmp2"; then
        echo "$POT: no changes"
    else
        cp "$TMP" "$POT"
        echo "$POT: updated"
    fi
else
    cp "$TMP" "$POT"
    echo "$POT: created"
fi

# 3. merge into every translation
for po in po/*.po; do
    [ -f "$po" ] || { echo "no po/*.po files yet"; break; }
    msgmerge --update --backup=none --quiet "$po" "$POT"
    printf '%s: ' "$po"
    msgfmt --statistics --output-file=/dev/null "$po"
done
