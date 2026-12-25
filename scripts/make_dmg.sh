#!/bin/zsh
# Builds Tactile.app (via build.sh) and packages it as dist/Tactile-<version>.dmg.
set -euo pipefail
cd "${0:A:h}/.."
VERSION="${1:-1.0.1}"
TACTILE_VERSION="$VERSION" ./scripts/build.sh
STAGE=$(mktemp -d)/Tactile
mkdir -p "$STAGE" dist
ditto build/Tactile.app "$STAGE/Tactile.app"
ln -s /Applications "$STAGE/Applications"
rm -f "dist/Tactile-$VERSION.dmg"
hdiutil create -volname "Tactile $VERSION" -srcfolder "$STAGE" -fs HFS+ -format UDZO -ov "dist/Tactile-$VERSION.dmg"
echo "Created dist/Tactile-$VERSION.dmg"
