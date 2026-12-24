#!/usr/bin/env bash

set -e

if command -v vtune >/dev/null 2>&1; then
    vtune_bin="$(command -v vtune)"
    vtune_dir="$(dirname "$vtune_bin")"
    # config="$(dirname "$vtune_dir")/backend/config.yml"

    # if [[ -f "$config" ]] && grep -q 'type: passphrase' "$config"; then
    #     sed -i 's/type: passphrase/type: anonymous/' "$config"
    # fi

    exec vtune-backend \
        --allow-remote-ui \
        --web-port=7788 \
        --enable-server-profiling \
        --usage-statistics-opt-out
fi