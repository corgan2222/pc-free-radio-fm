#!/bin/sh
# Packs the built plugin as FreeRadioFM-<version>.zip, laid out as it goes into the runner's folder.
#   sh tools/pack.sh [folder for the zip]      after src/pc/build.sh
set -e
cd "$(dirname "$0")/.."
SRC=. ASI=${ASI:-build/pc/FreeRadioFM.asi} OUT=${1:-dist}
VERSION=$(sed -n 's/^#define RADIO_VERSION "\(.*\)"/\1/p' "$SRC/src/player/radio_version.h" | tr -d '\r')
[ -n "$VERSION" ] || { echo "RADIO_VERSION not found"; exit 1; }
objdump -p "$ASI" | grep -q vise_plugin_init || { echo "$ASI is no VISE plugin"; exit 1; }
# Only what Windows brings along: a compiler's own DLL would be missing on the player's PC.
if objdump -p "$ASI" | sed -n 's/.*DLL Name: //p' | tr -d '\r' | grep -iE '^lib|pthread|msys'; then echo "needs the DLL above"; exit 1; fi
S=$OUT/stage
rm -rf "$S" "$OUT/FreeRadioFM-$VERSION.zip"
L=$S/plugins/FreeRadioFM/licenses
mkdir -p "$L"
cp "$ASI" "$S/plugins/FreeRadioFM.asi"
cp "$SRC/LICENSE" "$S/plugins/FreeRadioFM/LICENSE.txt"
T=$SRC/src/third_party
cp "$T/faad2/COPYING" "$L/faad2.txt"
cp "$T/libsmb2/COPYING" "$L/libsmb2.txt"
cp "$T/libsmb2/LICENCE-LGPL-2.1.txt" "$L/libsmb2-LGPL-2.1.txt"
cp "$T/minhook/LICENSE.txt" "$L/minhook.txt"
cp "$SRC/assets/Roboto-LICENSE.txt" "$L/roboto.txt"
cp "$SRC"/assets/fonts/OFL-*.txt "$L/"
echo "Free Radio FM $VERSION. Source code: https://github.com/corgan2222/pc-free-radio-fm${COMMIT:+/tree/$COMMIT}" > "$S/plugins/FreeRadioFM/SOURCE.txt"
python - "$S" "$OUT/FreeRadioFM-$VERSION.zip" <<'PY'
import pathlib, sys, zipfile
top = pathlib.Path(sys.argv[1])
with zipfile.ZipFile(sys.argv[2], "w", zipfile.ZIP_DEFLATED) as z:
    for f in sorted(p for p in top.rglob("*") if p.is_file()):
        z.write(f, f.relative_to(top).as_posix())
PY
rm -rf "$S"
(cd "$OUT" && sha256sum "FreeRadioFM-$VERSION.zip" > SHA256SUMS.txt)
echo "$OUT/FreeRadioFM-$VERSION.zip"
