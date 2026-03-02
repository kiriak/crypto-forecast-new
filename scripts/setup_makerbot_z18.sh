#!/usr/bin/env bash
set -euo pipefail

# MakerBot Z18 helper installer for Linux
# Installs Cura and creates desktop launcher.

if [[ "${EUID}" -eq 0 ]]; then
  SUDO=""
else
  SUDO="sudo"
fi

need_cmd() {
  command -v "$1" >/dev/null 2>&1
}

log() {
  echo "[setup] $*"
}

log "Installing dependencies..."
$SUDO apt-get update
$SUDO apt-get install -y \
  curl \
  wget \
  jq \
  fuse \
  libfuse2 \
  ca-certificates \
  xdg-utils

INSTALL_DIR="${HOME}/Applications"
mkdir -p "${INSTALL_DIR}"

log "Fetching latest Cura AppImage URL from GitHub API..."
CURA_URL="$(curl -fsSL https://api.github.com/repos/Ultimaker/Cura/releases/latest \
  | jq -r '.assets[] | select(.name|test("Linux-X64.AppImage$")) | .browser_download_url' \
  | head -n 1)"

if [[ -z "${CURA_URL}" || "${CURA_URL}" == "null" ]]; then
  log "Could not auto-detect latest Cura AppImage URL."
  exit 1
fi

CURA_APPIMAGE="${INSTALL_DIR}/Cura-latest.AppImage"
log "Downloading Cura to ${CURA_APPIMAGE} ..."
wget -O "${CURA_APPIMAGE}" "${CURA_URL}"
chmod +x "${CURA_APPIMAGE}"

BIN_DIR="${HOME}/.local/bin"
mkdir -p "${BIN_DIR}"
cat > "${BIN_DIR}/cura" <<'LAUNCHER'
#!/usr/bin/env bash
exec "$HOME/Applications/Cura-latest.AppImage" "$@"
LAUNCHER
chmod +x "${BIN_DIR}/cura"

mkdir -p "${HOME}/.local/share/applications"
cat > "${HOME}/.local/share/applications/cura.desktop" <<DESKTOP
[Desktop Entry]
Name=UltiMaker Cura
Exec=${HOME}/Applications/Cura-latest.AppImage
Terminal=false
Type=Application
Categories=Graphics;3DGraphics;
Icon=applications-graphics
DESKTOP

if [[ ":${PATH}:" != *":${BIN_DIR}:"* ]]; then
  log "${BIN_DIR} is not in PATH. Add this line to your shell profile:"
  echo 'export PATH="$HOME/.local/bin:$PATH"'
fi

log "Cura installation complete."
log "MakerBot Print desktop app may not be available on Linux. Use CloudPrint: https://cloudprint.makerbot.com/"
log "Next: open Cura, prepare model, then upload via CloudPrint to MakerBot Z18."
