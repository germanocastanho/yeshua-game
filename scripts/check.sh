#!/usr/bin/env bash
# Runs the linters, the import, the GUT suite, and the smoke test.
# Exits with 1 on any ERROR line or when a written test did not pass, because Godot
# and GUT exit with 0 in both cases.
set -u
cd "$(dirname "$0")/.."

logs=$(mktemp -d)
trap 'rm -rf "$logs"' EXIT
sources=(autoloads scenes scripts tests)
status=0

fail() {
	echo "FAILED: $1"
	status=1
}

uvx --from gdtoolkit==4.8.0 gdlint "${sources[@]}" > "$logs/lint" 2>&1 &
lint=$!
uvx --from gdtoolkit==4.8.0 gdformat --line-length=88 --check "${sources[@]}" \
	> "$logs/format" 2>&1 &
format=$!

# On a fresh clone the first import complains about translations not generated yet.
[ -d .godot ] || timeout 120 godot --headless --import > /dev/null 2>&1
timeout 120 godot --headless --import > "$logs/import" 2>&1
timeout 120 godot --headless --fixed-fps 60 -s addons/gut/gut_cmdln.gd \
	-gdir=res://tests -gexit > "$logs/tests" 2>&1 &
tests=$!
timeout 60 godot --headless --quit-after 120 > "$logs/smoke" 2>&1 &
smoke=$!

wait "$lint" || { cat "$logs/lint"; fail "gdlint"; }
wait "$format" || { cat "$logs/format"; fail "gdformat"; }
wait "$smoke" || fail "the smoke test did not finish"
wait "$tests" || fail "GUT reported failures or did not finish"

sed -i 's/\x1b\[[0-9;]*m//g' "$logs"/*
for log in import smoke tests; do
	grep -E -A5 'ERROR|\[Failed\]' "$logs/$log" && fail "errors in the $log output"
done

written=$(cat tests/test_*.gd | grep -c '^func test_')
passed=$(awk '/^Passing Tests/ { print $3 }' "$logs/tests")
[ "${passed:-0}" -eq "$written" ] || fail "not every written test passed"
echo "$written tests written, ${passed:-0} passed"
exit "$status"
