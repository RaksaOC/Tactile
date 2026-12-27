<picture><source media="(prefers-color-scheme: dark)" srcset="site/assets/mark-light.svg"><img src="site/assets/mark.svg" alt="" width="96"></picture>

# Tactile

**The only Mac utility app you will ever need.**

A menu-bar app that turns a MacBook's trackpad, hinge, sensors, notch and menu bar into tools: a control pad on the trackpad, Windows 11-style window snapping, clipboard history with images and files, a living notch, closed-lid mode, menu bar stats and widgets, and more than a dozen sensor tools. One small app instead of ten. Everything lives in one window with a page per tool.

**[Website](https://tactile.chanraksa.com)** · **[Download the latest DMG](https://github.com/RaksaOC/Tactile/releases/latest)** · Apple Silicon MacBook · macOS 14+

![Overview: every sensor, live](docs/images/overview.png)

### Storage
See what fills the disk, by group, then clean it by swiping: left for the bin, right to keep. The arrow keys and two fingers on the trackpad work too. Four piles are waiting after a scan:

- **Big files**, 100 MB and up
- **Duplicates**, compared by their full contents; one copy always stays, and APFS clones that would free nothing are left out
- **Old downloads**, untouched for two months
- **Leftovers**, caches of apps that are closed and build folders of projects that are quiet

A swipe only decides. Nothing moves until you review the bin, every file is checked again before it goes, it goes to the Trash, and **Put back** undoes it. Photo, music and video libraries are never offered, and files that live only in iCloud are left alone. The scan runs on this Mac and only reads.

![Storage](docs/images/storage.png)
![Swiping](docs/images/storage-swipe.png)

### Widgets
**On the desktop and in Notification Center:** 23 widgets in 43 sizes, in three looks (Ink, Dawn, Paper): storage, clean up, system, battery, Wi‑Fi, devices, ports, clipboard, now playing, focus timer, awake, lid, slaps, light, control pad, window layouts, switches, and everything at once. Medium and larger ones have buttons. Right-click the desktop, choose Edit Widgets, then Tactile. macOS limits how often a widget may refresh, so numbers that drift, like processor load, are minutes old rather than live.

**In the menu bar:** Storage, Control Pad, Window Layouts, Clipboard, Keep Awake, Lid Angle, Slap and Notch, each its own icon.

![Widgets](docs/images/widgets.png)

### Welcome tour
New installs open a short tour: what Tactile is, the control pad in action, a pick-your-tools step with the favourites already switched on, and the one permission it needs. Reopen it any time from the menu bar icon → Welcome Tour…

<p>
  <img src="docs/images/onboarding-1.png" width="32%" alt="Welcome">
  <img src="docs/images/onboarding-2.png" width="32%" alt="The control pad, animated">
  <img src="docs/images/onboarding-3.png" width="32%" alt="Pick your tools">
</p>

### Window snapping
Drag a window to the top of the screen and a bar of layouts appears: drop it into a zone, then pick the windows for the other zones. Or use the keys: ⌃⌥←/→/↑/↓ for halves (press again for ⅔ and ⅓), ⌃⌥U/I/J/K for quarters, ⌃⌥D/F/G and E/T for thirds, ⌃⌥↩ maximise, ⌃⌥C centre, ⌃⌥⌫ restore, ⌃⌥⌘←/→ move to the next display, ⌃⌥Z to pick a layout.

![Snap layouts bar](docs/images/snapbar.png)
![Window Snapping page](docs/images/windows.png)

### The notch
![Open notch with now playing and calendar](docs/images/notch-open.png)
![Notch tools tab: timer, live stats, shortcuts](docs/images/notch-tools.png)

Live activities in the closed notch:

<p>
  <img src="docs/images/notch-music.png" width="32%" alt="Now playing">
  <img src="docs/images/notch-airpods.png" width="32%" alt="AirPods connected, with battery levels">
  <img src="docs/images/notch-charger.png" width="32%" alt="Charger plugged in">
</p>

### Utilities
<table>
  <tr>
    <td><img src="docs/images/clipboard-popup.png" alt="Clipboard popup with text, image and file items"><br><sub>Clipboard popup (⇧⌘V): text, images and files</sub></td>
    <td><img src="docs/images/clipboard.png" alt="Clipboard settings and history"><br><sub>Clipboard history and settings</sub></td>
  </tr>
  <tr>
    <td><img src="docs/images/mouse.png" alt="Mouse & Scroll settings"><br><sub>Mouse & Scroll: per-device scrolling, pointer, buttons</sub></td>
    <td><img src="docs/images/menuBar.png" alt="Menu bar stats and icon hider"><br><sub>Menu Bar: system stats and tidy icons</sub></td>
  </tr>
  <tr>
    <td><img src="docs/images/tweaks.png" alt="Animation speed-ups and gesture haptics"><br><sub>Animations & Gestures: speed-ups and gesture haptics</sub></td>
    <td><img src="docs/images/awake.png" alt="Awake and closed-lid mode"><br><sub>Awake & Lid: closed-lid mode and keep-awake</sub></td>
  </tr>
</table>

### Ports, power and sensors
![Top-down ports visualizer](docs/images/ports-diagram.png)

<table>
  <tr>
    <td><img src="docs/images/power.png" alt="Power & Thermals: charger checker and 48-hour history"><br><sub>Power & Thermals: charger checker, battery and power history</sub></td>
    <td><img src="docs/images/ports.png" alt="Ports & Cables page with cable inspector"><br><sub>Ports & Cables: what each cable is actually doing</sub></td>
  </tr>
  <tr>
    <td><img src="docs/images/motion.png" alt="Motion: spirit level, seismograph, tilt-to-scroll"><br><sub>Motion: spirit level, seismograph, tilt-to-scroll, lid dial</sub></td>
    <td><img src="docs/images/hinge.png" alt="Hinge: live lid angle and screen fade"><br><sub>Hinge: live lid angle, screen fade, creak, reminders</sub></td>
  </tr>
  <tr>
    <td><img src="docs/images/slap.png" alt="Slap: accelerometer trace and actions"><br><sub>Slap: sounds and actions for single, double and triple slaps</sub></td>
    <td><img src="docs/images/haptics.png" alt="Haptics: Morse, feel the time, metronome"><br><sub>Haptics & Keyboard: Morse, feel-the-time, metronome, backlight effects</sub></td>
  </tr>
  <tr>
    <td><img src="docs/images/network.png" alt="Wi-Fi signal, speed and signal walk"><br><sub>Wi‑Fi & Network: signal, speed, signal walk</sub></td>
    <td><img src="docs/images/awake.png" alt="Awake & Lid: closed-lid mode and keep-awake sessions"><br><sub>Awake & Lid: closed-lid mode and keep-awake sessions</sub></td>
  </tr>
</table>

## Tools
| Page | What it does |
|---|---|
| Control Pad | Hold Right ⌥: the trackpad becomes edge sliders, buttons and drawn shapes |
| Window Snapping | Windows 11-style snap layouts when you drag a window to the top, snap assist for the other zones, edge and corner snapping, keyboard shortcuts with ½ → ⅔ → ⅓ cycling, gaps, restore on drag, portrait-aware layouts |
| Mouse & Scroll | Reverse the mouse wheel and trackpad separately, linear or smooth wheel scrolling, modifier keys while scrolling (sideways, slow, fast, zoom), pointer acceleration off or custom, back/forward buttons in every app, middle-button drag scrolling, button actions, double-click filter, per-app exceptions |
| Notch | Dynamic-Island notch: music, HUDs, charger/ports/Bluetooth (with AirPods battery) activities, alarm & metronome status, disk LED, shelf, mirror, calendar, stats |
| Clipboard | History of the text, images and files you copy. Press ⇧⌘V for a searchable popup by the pointer: ↩ pastes, ⌘1–9 quick-paste, pin and delete. Passwords marked private by password managers are skipped |
| Menu Bar | System stats in the menu bar (CPU with mini graph, GPU, memory, network, temperature, fans, power, disk) with detail menus and top processes; Tactile widgets (control pad, window layouts, clipboard, keep awake, lid angle, slap, notch) as their own menu bar icons with quick controls; hide menu bar icons behind an arrow |
| Animations & Gestures | Thirteen one-switch speed-ups (Mission Control, Dock, window, sheet, Quick Look, Finder animations, drag windows with ⌃⌘, key repeat), plus trackpad haptics for Mission Control, App Exposé, Spaces, pinch, spread and scroll ticks |
| Awake & Lid | Closed-lid mode: shut the lid and keep working on an external display, on battery or power, with no interruption when the charger is plugged in or out. Keep-awake sessions (timed, or while an app runs or a display is connected). Fail-safes: battery limit, heat, sleep when the lid is shut with no display, and a watchdog if the app dies |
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

The app is not notarized, so on first launch macOS will block it. Open it once, then go to System Settings → Privacy & Security and click **Open Anyway** near the bottom. Or run:

    xattr -dr com.apple.quarantine /Applications/Tactile.app

For reliable closed-lid mode, click **Install…** on the Awake & Lid page once. It asks for your password and adds `/etc/sudoers.d/tactile-awake`, which lets Tactile run only `pmset -a disablesleep 1` and `pmset -a disablesleep 0`. **Remove** on the same page deletes it.

Then grant Accessibility (and any other permission a feature asks for) on the **General & Permissions** page.

## Build
    ./scripts/build.sh          # builds, signs, installs ~/Applications/Tactile.app
    ./scripts/make_dmg.sh 1.0.0 # also packages dist/Tactile-1.0.0.dmg

Diagnostics: `--sensortest` (reads every sensor), `--awaketest` (closed-lid mode checks), `--mousetest` (scroll handling checks), `--utilitytest DIR` (clipboard, stats and tweaks checks), `--windowtest DIR` (window snapping on a test window), `--screenshots DIR --onboarding-only`, `--tour` (open the welcome tour again), `--screenshots DIR` (the README images), `--render-all DIR` (offscreen renders), `--probe 10`, `--selftest`, `--storagetest DIR` (scanner and moving rules on made-up files), `--storagescan DIR` (time a scan), `--widgets DIR` (draw every Mac widget).

Config: `~/Library/Application Support/Tactile/config.json` (new settings merge over defaults). Power history: `power-history.json` next to it. Alarm photos: `~/Pictures/Tactile Alarm`.

## Design
Tactile's look is **glass over aluminium**: machined surfaces, clear glass with a bright top edge, and a dawn behind it (tangerine, amber, cream and sky), with giant type, few words and spring motion. Four rules:

1. **Feel first.** Every tool answers to touch: a finger, a slap, a hinge. Haptics confirm what your eyes don't need to.
2. **Quiet until needed.** Nothing on screen until you ask for it, then it appears where your hands already are.
3. **Yours, and only yours.** No accounts and no analytics. What Tactile reads stays on your Mac; the only thing it fetches is album artwork, while Spotify is playing.
4. **Always reversible.** Every switch turns off cleanly and puts macOS back exactly how it was.

The website's sources are in `web/` (TypeScript, three.js, Lenis; `npm install && npm run build`, which checks the types first), built into `site/` and served at [tactile.chanraksa.com](https://tactile.chanraksa.com).

## How the code is laid out
```
Sources/Tactile/
  App/        start-up, the main window, the menu bar, onboarding, settings
  Models/     the saved settings and the shapes that can be drawn
  Services/   what talks to the Mac: sensors, multitouch, sound, light, keys, now playing
  Features/   one folder per area: Trackpad, Lid, Desk, Notch, Storage, Devices, Widgets
  UI/         the look they all share, and the panels that float over the desktop
  Testing/    the self-test and the screenshot tools
Sources/TactileKit      shared by the app and its widgets
Sources/TactileWidgets  the widgets on the Mac's desktop
web/src/
  models/     the types everything else is written against
  scene/      the 3D stage, the MacBook and what its screen shows
  content/    the film, the 24 tools, the notch
  audio/      every sound, made in the browser
```

## Contributing
`main` is protected: changes arrive through a pull request with one approval, and it can't be force-pushed or deleted. Branch off, open a pull request into `main`, and say how you checked it on a real MacBook.

## Good to know
- Other window snappers, mouse tools, clipboard managers, notch apps and menu bar hiders may want the same keys and gestures. If something acts up, turn off one of the two.
- A Mac kept awake with its lid shut still makes heat. Don't put it in a bag like that.
- The trackpad and some sensors are read through interfaces Apple doesn't document, so a macOS update can break a tool until Tactile is updated.
- Tactile is independent. Mac, MacBook and macOS are trademarks of Apple Inc., which has not made or endorsed it.

## License
[MIT](LICENSE). The website uses three.js and Lenis (MIT) and the Archivo typeface (SIL Open Font License).
