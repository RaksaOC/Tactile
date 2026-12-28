#!/bin/zsh
# Builds Tactile.app, signs it, and installs it to ~/Applications.
set -euo pipefail
cd "${0:A:h}/.."

APP=build/Tactile.app
VERSION="${TACTILE_VERSION:-1.5.0}"
BUILD="${TACTILE_BUILD:-6}"
IDENTITY="${HOLDPAD_SIGN_IDENTITY:-$(security find-identity -v -p codesigning | awk -F'"' '/Apple Development/{print $2; exit}')}"

# TACTILE_CONFIG=debug builds much faster while working on it.
CONFIG="${TACTILE_CONFIG:-release}"
swift build -c "$CONFIG" --arch arm64

rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp ".build/$CONFIG/Tactile" "$APP/Contents/MacOS/Tactile"
cp ".build/$CONFIG/TactileFan" "$APP/Contents/MacOS/TactileFan"

if [[ ! -f Resources/AppIcon.icns ]]; then
  ICONDIR=$(mktemp -d)/AppIcon.iconset; mkdir -p "$ICONDIR"
  swift scripts/make_icon.swift "$ICONDIR/../icon.png"
  for s in 16 32 128 256 512; do
    sips -z $s $s "$ICONDIR/../icon.png" --out "$ICONDIR/icon_${s}x${s}.png" >/dev/null
    sips -z $((s*2)) $((s*2)) "$ICONDIR/../icon.png" --out "$ICONDIR/icon_${s}x${s}@2x.png" >/dev/null
  done
  iconutil -c icns "$ICONDIR" -o Resources/AppIcon.icns
fi
cp Resources/AppIcon.icns "$APP/Contents/Resources/"

cat > "$APP/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleIdentifier</key><string>local.tactile.Tactile</string>
  <key>CFBundleName</key><string>Tactile</string>
  <key>CFBundleDisplayName</key><string>Tactile</string>
  <key>CFBundleExecutable</key><string>Tactile</string>
  <key>CFBundleIconFile</key><string>AppIcon</string>
  <key>CFBundlePackageType</key><string>APPL</string>
  <key>CFBundleShortVersionString</key><string>$VERSION</string>
  <key>CFBundleVersion</key><string>$BUILD</string>
  <key>LSMinimumSystemVersion</key><string>14.0</string>
  <key>LSUIElement</key><true/>
  <key>CFBundleURLTypes</key><array><dict><key>CFBundleURLName</key><string>local.tactile.Tactile</string><key>CFBundleURLSchemes</key><array><string>tactile</string></array></dict></array>
  <key>NSHighResolutionCapable</key><true/>
  <key>NSCameraUsageDescription</key><string>The camera powers the notch mirror, presence detection, hand gestures, posture reminders and theft-alarm photos. Frames are analysed on this Mac and never stored, except alarm photos.</string>
  <key>NSMicrophoneUsageDescription</key><string>Tactile listens for claps and whistles and shows a noise meter. Audio is analysed live and never recorded.</string>
  <key>NSAudioCaptureUsageDescription</key><string>Tactile changes the volume and equaliser of your apps, and turns what is playing into the notch visualizer. Nothing is recorded.</string>
  <key>NSBluetoothAlwaysUsageDescription</key><string>Tactile shows your Bluetooth devices and their battery levels, and can lock the Mac when a device walks away.</string>
  <key>NSLocationUsageDescription</key><string>macOS only shares the Wi-Fi network name with apps that have Location access. Tactile uses it for network-based actions.</string>
  <key>NSLocationWhenInUseUsageDescription</key><string>macOS only shares the Wi-Fi network name with apps that have Location access. Tactile uses it for network-based actions.</string>
  <key>NSCalendarsFullAccessUsageDescription</key><string>The notch shows your upcoming events.</string>
  <key>NSAppleEventsUsageDescription</key><string>Tactile reads what is playing in Music and Spotify to show it in the notch, switches Dark Mode with the room's light, and restarts, logs out or empties the Trash when you ask the launcher to.</string>
</dict></plist>
PLIST

# The Mac widgets
EXT="$APP/Contents/PlugIns/TactileWidgets.appex"
mkdir -p "$EXT/Contents/MacOS"
cp ".build/$CONFIG/TactileWidgets" "$EXT/Contents/MacOS/TactileWidgets"
cat > "$EXT/Contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>CFBundleIdentifier</key><string>local.tactile.Tactile.Widgets</string>
  <key>CFBundleName</key><string>TactileWidgets</string>
  <key>CFBundleDisplayName</key><string>Tactile</string>
  <key>CFBundleExecutable</key><string>TactileWidgets</string>
  <key>CFBundleInfoDictionaryVersion</key><string>6.0</string>
  <key>CFBundlePackageType</key><string>XPC!</string>
  <key>CFBundleSupportedPlatforms</key><array><string>MacOSX</string></array>
  <key>CFBundleShortVersionString</key><string>$VERSION</string>
  <key>CFBundleVersion</key><string>$BUILD</string>
  <key>LSMinimumSystemVersion</key><string>14.0</string>
  <key>NSExtension</key><dict><key>NSExtensionPointIdentifier</key><string>com.apple.widgetkit-extension</string></dict>
</dict></plist>
PLIST
# SwiftPM stamps the oldest system as the SDK; say which one it really was
# (without this macOS runs the app in its old look: no Liquid Glass anywhere).
SDK_VERSION="$(env -u SDKROOT xcrun --sdk macosx --show-sdk-version)"
for BIN in "$APP/Contents/MacOS/Tactile" "$EXT/Contents/MacOS/TactileWidgets"; do
  xcrun vtool -set-build-version macos 14.0 "$SDK_VERSION" -replace -output "$BIN" "$BIN"
done
codesign --force --sign "${IDENTITY:--}" --entitlements Resources/Widgets.entitlements "$EXT"

codesign --force --sign "${IDENTITY:--}" --identifier local.tactile.fan "$APP/Contents/MacOS/TactileFan"

if [[ -n "$IDENTITY" ]]; then
  codesign --force --sign "$IDENTITY" "$APP"
else
  codesign --force --sign - "$APP"
fi

DEST="$HOME/Applications/Tactile.app"
mkdir -p "$HOME/Applications"
pkill -x Tactile 2>/dev/null && sleep 0.5 || true
rm -rf "$DEST"
ditto "$APP" "$DEST"
echo "Installed $DEST (signed with: ${IDENTITY:-ad-hoc})"
