#!/usr/bin/env bash
# /* ---- 💫 https://github.com/JaKooLit 💫 ---- */  #
# Monitor AC/Battery power state and switch hypridle configs accordingly

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/hypr"
AC_CONFIG="$CONFIG_DIR/hypridle-ac.conf"
BATTERY_CONFIG="$CONFIG_DIR/hypridle-battery.conf"
DEFAULT_CONFIG="$CONFIG_DIR/hypridle.conf"
LOG_FILE="$HOME/.cache/hypridle-monitor.log"

mkdir -p "$(dirname "$LOG_FILE")"

# Function to detect AC power state
is_on_ac() {
    "$CONFIG_DIR/scripts/KeepAwake.sh" on-ac
}

# Function to switch hypridle config
switch_hypridle() {
    local config="$1"
    local power_state="$2"

    # Both power states use the same config if no profiles are installed.
    [[ -r "$AC_CONFIG" || -r "$BATTERY_CONFIG" ]] || return 0
    [[ -r "$config" ]] || config="$DEFAULT_CONFIG"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] Switching to $power_state config: $config" >> "$LOG_FILE"

    # hypridle is normally owned by hypridle.service, which picks the config
    # itself via hypridle-launch.sh. Restart it there so one daemon stays in
    # charge; only spawn manually when systemd is not running it.
    if systemctl --user is-enabled hypridle.service >/dev/null 2>&1; then
        systemctl --user restart hypridle.service >/dev/null 2>&1 && return
    fi

    # Kill existing hypridle
    pkill -u "$UID" -x hypridle 2>/dev/null
    sleep 0.5

    # Start new hypridle with appropriate config
    hypridle -c "$config" >/dev/null 2>&1 &
    disown
}

# "Never Sleep" / "Never Lock" are AC-only, drop them when the charger goes away
clear_keepawake() {
    "$CONFIG_DIR/scripts/KeepAwake.sh" reset --notify
}

# Main monitoring loop
main() {
    local last_state=""

    while true; do
        if is_on_ac; then
            if [[ "$last_state" != "AC" ]]; then
                switch_hypridle "$AC_CONFIG" "AC"
                last_state="AC"
            fi
        else
            if [[ "$last_state" != "Battery" ]]; then
                clear_keepawake
                switch_hypridle "$BATTERY_CONFIG" "Battery"
                last_state="Battery"
            fi
        fi

        sleep 5
    done
}

# If argument is "status", just print current state and exit
if [[ "$1" == "status" ]]; then
    if is_on_ac; then
        power_state=AC
        config="$AC_CONFIG"
    else
        power_state=Battery
        config="$BATTERY_CONFIG"
    fi
    if [[ -r "$config" ]]; then
        echo "$power_state Power - Using $power_state config"
    else
        echo "$power_state Power - Using default config"
    fi
    exit 0
fi

# Otherwise run the monitor loop
main
