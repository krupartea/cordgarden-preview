#!/bin/bash
# Installs the CordGarden VST3 and its synthetic kit on a Mac.
#
#   curl -fsSL https://raw.githubusercontent.com/krupartea/cordgarden-preview/main/install.sh | bash
#
# The files come down with curl, so macOS does not quarantine them: the plugin loads without anything to
# unblock. Running it again installs the newest release over the one that is there.
set -euo pipefail

from="${CORDGARDEN_FROM:-https://github.com/krupartea/cordgarden-preview/releases/latest/download}"
plugins="$HOME/Library/Audio/Plug-Ins/VST3"
kits="$HOME/Documents/CordGarden/Kits"

if [ "$(uname -s)" != Darwin ]; then
    echo "This installer is for macOS."
    exit 1
fi
version="$(sw_vers -productVersion)"
if [ "${version%%.*}" -lt 11 ]; then
    echo "CordGarden needs macOS 11 or later; this Mac has $version."
    exit 1
fi

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

echo "Downloading the plugin (10 MB)..."
curl -fL --progress-bar "$from/CordGarden-macOS-VST3.zip" -o "$work/plugin.zip"
echo "Downloading the synthetic kit (311 MB)..."
curl -fL --progress-bar "$from/CordGarden-Synthetic-Kit.zip" -o "$work/kit.zip"

if ! mkdir -p "$plugins" "$kits"; then
    echo "Could not make $kits."
    echo "If macOS asked whether Terminal may use your Documents folder, allow it and run this again."
    exit 1
fi

rm -rf "$plugins/CordGarden.vst3"
ditto -x -k "$work/plugin.zip" "$plugins"
xattr -dr com.apple.quarantine "$plugins/CordGarden.vst3" 2>/dev/null || true

rm -rf "$kits/Synthetic"
ditto -x -k "$work/kit.zip" "$kits"

echo
echo "Installed:"
echo "  $plugins/CordGarden.vst3"
echo "  $kits/Synthetic"
echo "CordGarden is a VST3 plugin: your music program finds it in that folder as it starts (quit and"
echo "open it again if it was open). In Cubase: Project > Add Track > Instrument, CordGarden is under Drum."
