#!/usr/bin/env bash

config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/hypr"
profile=battery
if "$config_dir/scripts/KeepAwake.sh" on-ac; then
    profile=ac
fi

config="$config_dir/hypridle-$profile.conf"
[[ -r "$config" ]] || config="$config_dir/hypridle.conf"
exec /usr/bin/hypridle -c "$config"
