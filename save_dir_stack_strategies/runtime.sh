#!/usr/bin/env bash

PANE_PID="$1"
PANE_KEY="$2"
RESURRECT_DIR="$3"

safe_file_key() {
	printf '%s' "$1" | tr ':.' '__'
}

runtime_file() {
	local key="$(safe_file_key "$PANE_KEY")"
	echo "${RESURRECT_DIR}/dir_stack_runtime/pane-${key}"
}

main() {
	[ -n "$PANE_KEY" ] || exit 0
	[ -n "$RESURRECT_DIR" ] || exit 0
	local file
	file="$(runtime_file)"
	[ -f "$file" ] || exit 0
	cat "$file"
}
main
