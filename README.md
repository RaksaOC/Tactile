# Tactile

A menu-bar app that turns a MacBook's hardware and sensors into tools. Everything lives in one window (menu bar icon → Open Tactile…, ⌘,) with a page per tool, plus an Overview dashboard of every live sensor.

## Tools
| Page | What it does |
|---|---|
| Control Pad | Hold Right ⌥: the trackpad becomes edge sliders, buttons and drawn shapes |
| Notch | Dynamic-Island notch: music, HUDs, charger/ports/Bluetooth (with AirPods battery) activities, alarm & metronome status, disk LED, shelf, mirror, calendar, stats |
| Slap | Slap the Mac for sounds; single/double/triple slap actions |
| Knock Codes | Gentle knock patterns ("2 1", "3 1"…) run actions |
| Hinge | Live angle overlay, two-way screen fade, creak sound, lid flick action, break and screen-angle reminders |

## Sensors
| Page | Hardware | Features |
|---|---|---|
| Motion & Alarm | Accelerometer + gyroscope (SPU 0xFF00/3, /9) | Spirit level, seismograph, desk/lap/carried detection, carry lock, tilt-to-scroll and lid dial (hold Right ⌘), theft alarm (siren, photo, Touch ID disarm) |
| Ambient Light | ALS (HID event system) | Lux meter, automatic Dark Mode, cover-the-sensor wave gesture |
| Trackpad Force | MultitouchSupport pressure | Scale (grams), pressure sketch pad, signature pad (PNG export), drum pads, two-octave piano (GS sound bank) |
| Sound | Microphone, CoreAudio process tap | Noise meter, double-clap and whistle commands, real-audio notch visualizer |
| Camera | Vision | Presence (dim/lock/pause when away), open-palm and peace-sign gestures, posture reminders |
| Haptics & Keyboard | Taptic Engine, keyboard backlight | Haptic Morse, feel-the-time minute repeater, metronome, haptic focus timer, breathing / flash / music-pulse backlight |

## Hardware
| Page | Features |
|---|---|
| Ports & Cables | Top-down port visualizer, cable inspector (lanes, active/optical, orientation), live transfer per external drive |
| Power & Thermals | Charger checker, battery + power history charts, SoC/battery/SSD temperatures, fan speeds, heat alerts |
| Bluetooth | Paired devices, RSSI, AirPods L/R/case battery, proximity lock |
| Wi‑Fi & Network | Signal/noise/link rate, speed graphs, signal walk (rank rooms), actions when joining a network |
| Disks | Live read/write per drive, notch activity LED |

Sensors run only while a feature or an open page needs them.

## Install
Download `Tactile-<version>.dmg` from Releases, open it and drag Tactile to Applications.

Requirements: Apple Silicon MacBook, macOS 14 or later.

The app is not notarized, so on first launch macOS will block it. Right-click Tactile → Open, or run:

    xattr -dr com.apple.quarantine /Applications/Tactile.app

Then grant Accessibility (and any other permission a feature asks for) on the **General & Permissions** page.

## Build
    ./scripts/build.sh          # builds, signs, installs ~/Applications/Tactile.app
    ./scripts/make_dmg.sh 1.0.0 # also packages dist/Tactile-1.0.0.dmg

Diagnostics: `--sensortest` (reads every sensor), `--render-all DIR` (offscreen renders), `--probe 10`, `--selftest`.

Config: `~/Library/Application Support/Tactile/config.json` (new settings merge over defaults). Power history: `power-history.json` next to it. Alarm photos: `~/Pictures/Tactile Alarm`.
