#!/usr/bin/env bash
set -euo pipefail

goxel_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
goxel_state="${XDG_STATE_HOME:-$HOME/.local/state}/goxel-cloud"
mkdir -p "$goxel_state"

if [[ "${1:-}" == "--background" ]]; then
    nohup bash "$goxel_root/.devcontainer/start-goxel.sh" \
        > "$goxel_state/desktop.log" 2>&1 < /dev/null &
    echo "Iniciando o Goxel. Log: $goxel_state/desktop.log"
    exit 0
fi

# Hold the lock throughout the application's lifetime to avoid duplicate windows.
exec 9> "$goxel_state/desktop.lock"
if ! flock -n 9; then
    echo 'O Goxel já está aberto neste desktop.'
    exit 0
fi

if [[ ! -x "$goxel_root/goxel" ]]; then
    echo 'Goxel não compilado. Execute: bash .devcontainer/setup.sh' >&2
    exit 1
fi

export DISPLAY="${DISPLAY:-:1}"
export LIBGL_ALWAYS_SOFTWARE="${LIBGL_ALWAYS_SOFTWARE:-1}"
export GALLIUM_DRIVER="${GALLIUM_DRIVER:-llvmpipe}"

# Desktop startup and Codespaces lifecycle hooks run separately.
goxel_display_ready=false
for ((attempt = 0; attempt < 60; attempt++)); do
    if xdpyinfo -display "$DISPLAY" > /dev/null 2>&1; then
        goxel_display_ready=true
        break
    fi
    sleep 1
done
if [[ "$goxel_display_ready" != true ]]; then
    echo "O desktop $DISPLAY não iniciou em 60 segundos. Consulte /tmp/container-init.log." >&2
    exit 1
fi

mkdir -p "$goxel_root/projetos"
cd "$goxel_root/projetos"
exec "$goxel_root/goxel"
