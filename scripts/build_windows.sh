#!/usr/bin/env bash
# Exports the game for Windows, lets the robot play the exported file, and zips it.
# With Wine installed, also proves that the .exe opens.
# Usage: scripts/build_windows.sh <output folder>
# Needs the Godot 4.8 export template and, for Wine, xvfb-run.
set -eu
out=$(realpath -m "$1")
cd "$(dirname "$0")/.."

logs=$(mktemp -d)
trap 'rm -rf "$logs"' EXIT
mkdir -p "$out"

run() { # name of the log, command...
	local log="$logs/$1"
	shift
	if ! timeout 180 "$@" > "$log" 2>&1 || grep -q 'ERROR' "$log"; then
		cat "$log"
		echo "FAILED: $*"
		exit 1
	fi
}

# On a fresh clone the first import complains about translations not generated yet.
[ -d .godot ] || timeout 120 godot --headless --import > /dev/null 2>&1
run import godot --headless --import
run export godot --headless --export-release Windows "$out/Yeshua.exe"

# Inside the project folder the engine would replace whatever the build lacks.
run robot env -C "$out" godot --headless --fixed-fps 60 --main-pack Yeshua.exe \
	-s "$PWD/scripts/robot.gd"
grep 'ROBOT' "$logs/robot"

if command -v wine > /dev/null; then
	export WINEPREFIX="$logs/wine" WINEDEBUG=-all WINEDLLOVERRIDES="mscoree,mshtml="
	run window xvfb-run -a wine "$out/Yeshua.exe" --audio-driver Dummy --quit-after 120
	echo "WINE: the .exe opens and closes without errors"
fi

cp scripts/licenses.txt "$out/LICENCAS.txt"
python3 -I - "$out" <<'PY'
import sys
import zipfile
from pathlib import Path

out = Path(sys.argv[1])
with zipfile.ZipFile(out / "yeshua-win.zip", "w", zipfile.ZIP_DEFLATED) as archive:
    for name in ("Yeshua.exe", "LICENCAS.txt"):
        archive.write(out / name, name)
PY
sha256sum "$out/yeshua-win.zip"
