#!/bin/bash
# Installs CordCollector, the app that records a drum kit for CordGarden, on a Mac.
#
#   curl -fsSL https://raw.githubusercontent.com/krupartea/cordgarden-preview/main/install-collector.sh | bash
#
# The app comes down with curl, so macOS does not quarantine it: it opens without anything to unblock.
# It goes into /Applications, or into the Applications folder in your home folder when this account
# may not write to /Applications. Running it again installs the newest release over the one that is there.
set -euo pipefail

from="${CORDGARDEN_FROM:-https://github.com/krupartea/cordgarden-preview/releases/latest/download}"
apps="${CORDCOLLECTOR_APPS:-/Applications}"

if [ "$(uname -s)" != Darwin ]; then
    echo "This installer is for macOS."
    exit 1
fi
version="$(sw_vers -productVersion)"
if [ "${version%%.*}" -lt 11 ]; then
    echo "CordCollector needs macOS 11 or later; this Mac has $version."
    exit 1
fi
if pgrep -xq CordCollector; then
    echo "CordCollector is open. Quit it (CordCollector > Quit), then run this again."
    exit 1
fi
if [ ! -w "$apps" ]; then
    apps="$HOME/Applications"
fi

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

echo "Downloading CordCollector (12 MB)..."
curl -fL --progress-bar "$from/CordCollector-macOS.zip" -o "$work/app.zip"

mkdir -p "$apps"
rm -rf "$apps/CordCollector.app"
ditto -x -k "$work/app.zip" "$apps"
xattr -dr com.apple.quarantine "$apps/CordCollector.app" 2>/dev/null || true

echo
echo "Installed:"
echo "  $apps/CordCollector.app"
echo "Open it like any app: press Command and Space, type CordCollector and press Return."
echo "The first time, it asks to use the microphone: allow it, that is how it hears your interface."
