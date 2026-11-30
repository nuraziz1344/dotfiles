#!/usr/bin/env bash

set -euo pipefail

is_on_ac() {
    local supply type online scope
    for supply in "${KEEP_AWAKE_POWER_SUPPLY_DIR:-/sys/class/power_supply}"/*; do
        [[ -r "$supply/type" && -r "$supply/online" ]] || continue
        read -r type < "$supply/type" || continue
        case "$type" in
            Mains|USB*) ;;
            *) continue ;;
        esac
        if [[ -r "$supply/scope" ]] && read -r scope < "$supply/scope" && [[ "$scope" == Device ]]; then
            continue
        fi
        if read -r online < "$supply/online" && [[ "$online" == 1 ]]; then
            return 0
        fi
    done
    return 1
}

usage() {
    echo 'Usage: KeepAwake.sh {status|toggle} {lock|sleep} | guard {lock|sleep} COMMAND [ARGS...] | reset [--notify] | on-ac' >&2
    exit 2
}

notify() {
    notify-send -a 'Keep Awake' "$@" || true
}

action=${1:-}
mode=${2:-}
case "$action" in
    on-ac)
        is_on_ac
        exit ;;
    reset)
        [[ $# == 1 || ( $# == 2 && "$mode" == --notify ) ]] || usage ;;
    status|toggle|guard)
        case "$mode" in
            lock)
                label='Never Lock'
                icon=''
                active_icon=''
                enable_hint='Click to turn on Never Lock and Never Sleep.'
                effect='Automatic screen lock is paused.' ;;
            sleep)
                label='Never Sleep'
                icon=''
                active_icon=''
                enable_hint='Click to turn on.'
                effect='The display stays on while idle.' ;;
            *) usage ;;
        esac ;;
    *) usage ;;
esac

state_dir="${XDG_RUNTIME_DIR:-/run/user/$UID}/hypr-keepawake"
if [[ "$action" == guard ]]; then
    (( $# >= 3 )) || usage
    if is_on_ac && [[ -e "$state_dir/$mode" ]]; then
        exit 0
    fi
    exec "${@:3}"
fi

umask 077
mkdir -p -- "$state_dir"
exec {state_lock}>"$state_dir/.lock"
flock "$state_lock"

state=off
cleared=false
if [[ "$action" == reset ]] || ! is_on_ac; then
    state=unavailable
    if [[ -e "$state_dir/lock" || -e "$state_dir/sleep" ]]; then
        rm -f -- "$state_dir/lock" "$state_dir/sleep"
        cleared=true
    fi
elif [[ -e "$state_dir/$mode" ]]; then
    state=on
fi

if [[ "$action" == toggle && "$state" != unavailable ]]; then
    if [[ "$state" == on ]]; then
        rm -f -- "$state_dir/$mode"
    elif [[ "$mode" == lock && ! -e "$state_dir/sleep" ]]; then
        : > "$state_dir/sleep"
        if ! : > "$state_dir/lock"; then
            rm -f -- "$state_dir/sleep"
            exit 1
        fi
    else
        : > "$state_dir/$mode"
    fi
fi
exec {state_lock}>&-

if "$cleared" || [[ "$action" == toggle && "$state" != unavailable ]]; then
    pkill -RTMIN+8 -u "$UID" -x waybar || true
fi
if "$cleared" && [[ "$action" != reset || "$mode" == --notify ]]; then
    notify 'Keep Awake disabled' 'Automatic lock and display timeout are restored.'
fi

case "$action" in
    status)
        case "$state" in
            on) icon=$active_icon; tooltip="$label: On. $effect Click to turn off." ;;
            off) tooltip="$label: Off. $enable_hint" ;;
            unavailable) tooltip="$label: Unavailable on battery. Connect the charger to enable." ;;
        esac
        printf '{"text":"%s","tooltip":"%s","class":"%s"}\n' "$icon" "$tooltip" "$state" ;;
    toggle)
        if [[ "$state" == unavailable ]]; then
            notify "$label" 'Connect the charger to enable this switch.'
        fi ;;
esac
