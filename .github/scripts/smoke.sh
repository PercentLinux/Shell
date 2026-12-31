#!/usr/bin/env bash
# Starts a headless sway, runs Percent Shell on it, takes a screenshot and
# fails if the shell does not load cleanly. Runs as a normal user in CI.
set -u

: "${WORKSPACE:?}" "${OUT:?}"

export XDG_RUNTIME_DIR=/tmp/xdg-runtime
mkdir -p "$XDG_RUNTIME_DIR"
chmod 700 "$XDG_RUNTIME_DIR"

export WLR_BACKENDS=headless
export WLR_LIBINPUT_NO_DEVICES=1
export WLR_RENDERER=pixman
export QT_QUICK_BACKEND=software
export QT_QPA_PLATFORM=wayland

fail=0

# 1. Compositor
: > /tmp/sway.conf
sway -c /tmp/sway.conf > "$OUT/sway.log" 2>&1 &
sway_pid=$!

socket=""
for _ in $(seq 1 30); do
    socket=$(find "$XDG_RUNTIME_DIR" -maxdepth 1 -name 'wayland-*' ! -name '*.lock' -printf '%f\n' | head -n1)
    [ -n "$socket" ] && break
    sleep 1
done
if [ -z "$socket" ]; then
    echo "::error::sway did not create a Wayland socket"
    cat "$OUT/sway.log"
    exit 1
fi
export WAYLAND_DISPLAY="$socket"
echo "Compositor ready on $WAYLAND_DISPLAY"

# 2. Shell
mkdir -p "$HOME/.config/quickshell"
ln -sfn "$WORKSPACE" "$HOME/.config/quickshell/percent"

qs -c percent > "$OUT/qs.log" 2>&1 &
qs_pid=$!
sleep 10

# 3. Screenshot
grim "$OUT/screenshot.png" 2> "$OUT/grim.log" || {
    echo "::warning::grim could not take a screenshot"
    cat "$OUT/grim.log"
}

# 4. Checks
if ! kill -0 "$qs_pid" 2>/dev/null; then
    echo "::error::quickshell exited early"
    fail=1
fi
if grep -Eq '\.qml:[0-9]+:[0-9]+|Failed to load|failed to load' "$OUT/qs.log"; then
    echo "::error::QML errors found in the quickshell log"
    grep -E '\.qml:[0-9]+:[0-9]+|Failed to load|failed to load' "$OUT/qs.log" | head -n 30
    fail=1
fi

echo "----- quickshell log -----"
cat "$OUT/qs.log"

kill "$qs_pid" "$sway_pid" 2>/dev/null || true
exit "$fail"
