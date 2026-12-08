#!/usr/bin/env bash
set -euo pipefail

goxel_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$goxel_root"

echo 'Compilando o Goxel no Codespaces. A primeira inicialização pode levar alguns minutos.'
# Limit parallel compilation for the smallest Codespaces machine.
# New compiler warnings in bundled libraries should not prevent installation.
scons -j2 mode=release werror=0
./goxel --version

mkdir -p "$goxel_root/projetos" "$HOME/Desktop" "$HOME/.local/share/applications"
cat > "$HOME/Desktop/Goxel.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Goxel
Comment=Editor voxel executado na nuvem
Exec=bash "$goxel_root/.devcontainer/start-goxel.sh"
Icon=$goxel_root/data/icons/icon128.png
Terminal=false
Categories=Graphics;3DGraphics;
EOF
chmod +x "$HOME/Desktop/Goxel.desktop"
cp "$HOME/Desktop/Goxel.desktop" "$HOME/.local/share/applications/goxel-cloud.desktop"

echo 'Instalação concluída. Abra a porta 6080, clique em Connect e use a senha vscode.'
echo 'Salve seus modelos na pasta projetos dentro deste repositório.'
