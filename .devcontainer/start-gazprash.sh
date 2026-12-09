#!/usr/bin/env bash
set -euo pipefail

workspace_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
gaz_binary="$workspace_root/projetos/ferramentas/gazprash/bin/pix2dTo3dApp"
gaz_state="${XDG_STATE_HOME:-$HOME/.local/state}/gazprash"
mkdir -p "$gaz_state"

if [[ "${1:-}" == "--background" ]]; then
    nohup bash "$workspace_root/.devcontainer/start-gazprash.sh" \
        > "$gaz_state/desktop.log" 2>&1 < /dev/null &
    echo "Abrindo GazPrash. Log: $gaz_state/desktop.log"
    exit 0
fi

exec 9> "$gaz_state/desktop.lock"
if ! flock -n 9; then
    echo 'O GazPrash já está aberto neste desktop.'
    exit 0
fi
if [[ ! -x "$gaz_binary" ]]; then
    echo 'Execute primeiro: bash .devcontainer/install-gazprash.sh' >&2
    exit 1
fi

export DISPLAY="${DISPLAY:-:1}"
export GDK_BACKEND=x11
export LIBGL_ALWAYS_SOFTWARE="${LIBGL_ALWAYS_SOFTWARE:-1}"
export GALLIUM_DRIVER="${GALLIUM_DRIVER:-llvmpipe}"
export WEBKIT_DISABLE_DMABUF_RENDERER=1

gaz_display_ready=false
for ((attempt = 0; attempt < 60; attempt++)); do
    if xdpyinfo -display "$DISPLAY" > /dev/null 2>&1; then
        gaz_display_ready=true
        break
    fi
    sleep 1
done
if [[ "$gaz_display_ready" != true ]]; then
    echo "O desktop $DISPLAY não iniciou em 60 segundos. Consulte /tmp/container-init.log." >&2
    exit 1
fi

cd "$workspace_root/projetos"
exec "$gaz_binary"
