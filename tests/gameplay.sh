#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT

gcc -x objective-c src/main.m src/player.m -x c src/str.c -x c - \
    -I src/include -std=c23 -lobjc -Wl,--wrap=rand -o "$test_dir/game" <<'EOF'
int __wrap_rand(void) {
    return 0;
}
EOF

output=$(printf '1\nAda\n\n4\n2\n' | timeout 5 "$test_dir/game")
printf '%s\n' "$output" | grep -F 'The glorb attacks you!' >/dev/null
printf '%s\n' "$output" | grep -F 'Name: Ada' >/dev/null
printf '%s\n' "$output" | grep -F 'Health: 50' >/dev/null
printf '%s\n' "$output" | grep -F 'Exiting...' >/dev/null
