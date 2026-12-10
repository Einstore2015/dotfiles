#!/bin/sh
set -eu

hook_marker='# Load personal settings managed by chezmoi.'

# Append only our loading block so tool installers can keep using the local rc.
append_hook() {
    rc_file=$1
    if [ -f "$rc_file" ]; then
        if grep -Fqx "$hook_marker" "$rc_file"; then
            return
        else
            grep_status=$?
            [ "$grep_status" -eq 1 ] || return "$grep_status"
        fi
    fi

    mkdir -p "$(dirname "$rc_file")"
    {
        if [ -s "$rc_file" ]; then
            printf '\n'
        fi
        printf '%s\n' "$hook_marker"
        cat
    } >> "$rc_file"
}

append_hook "$CHEZMOI_DEST_DIR/.bashrc" <<'BASH'
if [[ $- == *i* ]] && [ -r "$HOME/.config/bash/personal.bash" ]; then
    . "$HOME/.config/bash/personal.bash"
fi
BASH

append_hook "$CHEZMOI_DEST_DIR/.config/fish/config.fish" <<'FISH'
if status is-interactive; and test -r "$__fish_config_dir/personal.fish"
    source "$__fish_config_dir/personal.fish"
end
FISH
