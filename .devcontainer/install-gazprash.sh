#!/usr/bin/env bash
set -euo pipefail

if [[ "${CODESPACES:-}" != "true" ]]; then
    echo 'Execute este instalador no terminal do GitHub Codespaces.' >&2
    exit 1
fi

workspace_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
gaz_revision='65ccdf72b564567925a7ff3557960f08b4daed54'
gaz_home="$workspace_root/projetos/ferramentas/gazprash"
gaz_source="$gaz_home/source-$gaz_revision"
gaz_state="${XDG_STATE_HOME:-$HOME/.local/state}/gazprash"
mkdir -p "$gaz_home/bin" "$gaz_state"
exec 8> "$gaz_state/install.lock"
if ! flock -n 8; then
    echo 'A instalação do GazPrash já está em andamento.' >&2
    exit 1
fi
trap 'echo "A instalação parou na linha $LINENO. O erro aparece acima; envie-o nesta conversa." >&2' ERR

echo '[1/4] Instalando dependências no Codespaces...'
sudo -n apt-get update
sudo -n env DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    build-essential pkg-config git golang-go nodejs npm \
    libgtk-3-dev libwebkit2gtk-4.1-dev libgl1-mesa-dri libglx-mesa0 x11-utils util-linux

echo '[2/4] Baixando o projeto original do GazPrash...'
if [[ ! -d "$gaz_source/.git" ]]; then
    mkdir -p "$gaz_source"
    git -C "$gaz_source" init
    git -C "$gaz_source" remote add origin https://github.com/GazPrash/2d-to-3d-voxelizer.git
    git -C "$gaz_source" fetch --depth 1 origin "$gaz_revision"
    git -C "$gaz_source" checkout --detach FETCH_HEAD
fi
if [[ "$(git -C "$gaz_source" rev-parse HEAD)" != "$gaz_revision" ]]; then
    echo 'A cópia existente usa outra revisão. Ela foi preservada; verifique a pasta source.' >&2
    exit 1
fi
if [[ -n "$(git -C "$gaz_source" status --porcelain --untracked-files=no)" ]]; then
    echo 'Há alterações no código baixado. Elas foram preservadas; não vou sobrescrevê-las.' >&2
    exit 1
fi

echo '[3/4] Compilando a interface e o aplicativo...'
cd "$gaz_source/frontend"
npm ci --no-audit --no-fund
npm run build
cd "$gaz_source"
export GOTOOLCHAIN=auto
export GOMAXPROCS=2
export GOMEMLIMIT=2GiB
# Ubuntu 24.04 supplies WebKitGTK 4.1. Wails' generated bindings are in the source.
CGO_ENABLED=1 go build -p 2 -tags desktop,production,webkit2_41 \
    -ldflags '-w -s' -o "$gaz_home/bin/pix2dTo3dApp" .

mkdir -p "$workspace_root/projetos/exemplos-gazprash" "$HOME/.local/share/applications"
cp -n "$gaz_source"/demos/*.png "$workspace_root/projetos/exemplos-gazprash/"
cat > "$HOME/.local/share/applications/gazprash.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=GazPrash - Pixel Art para 3D
Comment=Conversor original 2D to 3D Voxelizer
Exec=bash "$workspace_root/.devcontainer/start-gazprash.sh"
Icon=applications-graphics
Terminal=false
Categories=Graphics;3DGraphics;
EOF

echo '[4/4] Abrindo o aplicativo no desktop remoto...'
bash "$workspace_root/.devcontainer/start-gazprash.sh" --background
echo 'Pronto. Abra PORTAS > 6080 > globo e procure a janela pix2dTo3dApp.'
echo 'Para testar: Upload Image > /workspaces/goxel/projetos/exemplos-gazprash/hatman.png > Generate 3D.'
echo 'Em outro nome de workspace, use a pasta projetos/exemplos-gazprash correspondente.'
