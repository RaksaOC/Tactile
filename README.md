<picture><source media="(prefers-color-scheme: dark)" srcset="site/assets/mark-light.svg"><img src="site/assets/mark.svg" alt="" width="96"></picture>

# Tactile

**The only Mac utility app you will ever need.**

A menu-bar app that turns a MacBook's trackpad, hinge, sensors, notch and menu bar into tools: a control pad on the trackpad, Windows 11-style window snapping, a launcher, a switcher for every window, clipboard history with images and files, a volume slider for every app and an equaliser, a charge limit, a living notch, closed-lid mode, menu bar stats and widgets, and more than a dozen sensor tools. One small app instead of ten. Everything lives in one window with a page per tool.

**[Website](https://tactile.chanraksa.com)** · **[Download the latest DMG](https://github.com/RaksaOC/Tactile/releases/latest)** · Apple Silicon MacBook · macOS 14+

![Dashboard: how the Mac is doing, and a switch for every feature](docs/images/overview.png)

The **Dashboard** shows how the Mac is doing, and has a switch for every feature. **All off** turns everything off at once and remembers what was on. Press ⌘F to search the sidebar: it finds pages and the settings on them.

### Launcher
One box for everything: press ⌥Space (or ⌘Space, your choice) and type.

- **Apps, files and System Settings**, with what you pick moving up
- **Sums and units**: `18% of 240`, `5 km in miles`, `time in tokyo`
- **Commands**: `timer 10`, `left half`, `lock`, `dark mode`, `quit safari`, every Tactile page, and your macOS Shortcuts
- **Words**: `define hinge`, `clip` for clipboard history, your own snippets and web searches (`yt`, `wiki`, `maps`, or any address you add)

Tab shows what else can be done with a result, ⌘↩ shows a file in the Finder, ⌘C copies.

<p>
  <img src="docs/images/launcher-sum.png" width="48%" alt="The launcher working out 18% of 240">
  <img src="docs/images/launcher-actions.png" width="48%" alt="More actions for an app">
</p>

![Launcher page](docs/images/launcher.png)

### Switcher
Hold ⌥ and press Tab (or ⌘Tab, your choice): every window, the last used first, with a picture of each. Let go to switch. Minimised windows, hidden apps, full screen windows and other Spaces are in the list too. While it is open, `W` closes a window, `M` minimises it, `H` hides the app, `Q` quits it, and the key above Tab shows only that app's windows. `F` takes a window in or out of full screen and `D` sends it to the next screen. With several screens you choose where the switcher opens, whether it lists only that screen's windows, and whether the window you pick comes to you. Pictures need Screen Recording; without it you get big icons.

![Switcher](docs/images/switcher.png)

### Charging
Drag the marker on the battery and charging stops there. macOS itself keeps the limit, so it holds while the Mac sleeps and when Tactile is closed. **Charge to 100% once** for a trip, be full by a set time on the days you choose, run down to a level while plugged in, or pause while the battery is hot. Needs macOS 26.4 or later; limits below 80% need macOS 27 and your password once.

**Low battery**: at 10%, or wherever you set it, a heart breaks in the notch and stays there until you plug in. Pick another picture, your own words, a sound, and how often it reminds you.

![Charging](docs/images/charge.png)

### Mixer and equaliser
A volume slider for every app that plays sound, up to 150%, with its own equaliser preset and its own output if you like. The ten-band equaliser works on everything the Mac plays: drag the curve or pick a preset. macOS asks once to let Tactile capture system audio; nothing is recorded.

![Mixer and equaliser](docs/images/mixer.png)

### Alive
Panels don't just appear, they arrive. Pick one of seven effects and everything Tactile shows on screen follows it: **Mist**, **Fold**, **Thread**, **Ribbon**, **Droplet**, **Stardust** and **Symbiote**. Set how strong and how fast, or turn it off, on the Look page.

![Droplet](docs/images/alive-droplet.png)
![Stardust](docs/images/alive-stardust.png)
![Ribbon](docs/images/alive-ribbon.png)
![Symbiote](docs/images/alive-symbiote.png)

### Live wallpaper, ring light and look
**Live Wallpaper** puts a moving scene behind your icons, and many answer to the pointer. **Ring Light** lights your face from the edges of the screen, from its page or the notch's camera tab. **Look** changes Tactile itself: its colours, corners, contrast, brightness and lettering.

![Live wallpapers](docs/images/wallpaper.png)
![Ring Light](docs/images/ring.png)
![Look](docs/images/look.png)

### Stats and fans
**Stats** shows the processor core by core, memory, graphics, network, disk, heat, and which apps use them. **Fans** follows a curve you draw, a steady speed, or macOS. Tactile asks for your password once to set speeds, stays inside the range each fan reports, and macOS takes the fans back whenever Tactile quits.

![Fans](docs/images/fans.png)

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

**In the menu bar:** Storage, Charging, Sound Mixer, Control Pad, Window Layouts, Clipboard, Keep Awake, Lid Angle, Slap and Notch, each its own icon.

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
| Launcher | Apps, files, settings, sums, units, commands, windows, clipboard, dictionary, web searches and snippets from one box |
| Switcher | Every window behind ⌥Tab or ⌘Tab, with pictures; close, minimise, hide and quit from the list |
| Mixer & Equaliser | Volume, mute, equaliser preset and output for each app; a ten-band equaliser for the whole Mac |
| Control Pad | Hold Right ⌥: the trackpad becomes edge sliders, buttons and drawn shapes |
| Window Snapping | Snap layouts when you drag a window to the top, snap assist for the other zones, edge and corner snapping, keyboard shortcuts with ½ → ⅔ → ⅓ cycling, gaps, restore on drag, portrait-aware layouts |
| Mouse & Scroll | Reverse the mouse wheel and trackpad separately, linear or smooth wheel scrolling, modifier keys while scrolling (sideways, slow, fast, zoom), pointer acceleration off or custom, back/forward buttons in every app, middle-button drag scrolling, button actions, double-click filter, per-app exceptions |
| Notch | Dynamic-Island notch: swipe sideways between tabs; what your AI coding agents are doing, music, HUDs, charger/ports/Bluetooth (with AirPods battery) activities, alarm & metronome status, disk LED, shelf, mirror, calendar, stats |
| Clipboard | History of the text, images and files you copy. Press ⇧⌘V for a searchable popup by the pointer: ↩ pastes, ⌘1–9 quick-paste, pin and delete. Passwords marked private by password managers are skipped |
| Menu Bar | System stats in the menu bar (CPU with mini graph, GPU, memory, network, temperature, fans, power, disk) with detail menus and top processes; Tactile widgets (control pad, window layouts, clipboard, keep awake, lid angle, slap, notch) as their own menu bar icons with quick controls; hide menu bar icons behind an arrow |
| Animations & Gestures | Thirteen one-switch speed-ups (Mission Control, Dock, window, sheet, Quick Look, Finder animations, drag windows with ⌃⌘, key repeat), plus trackpad haptics for Mission Control, App Exposé, Spaces, pinch, spread and scroll ticks |
| Awake & Lid | Closed-lid mode: shut the lid and keep working on an external display, on battery or power, with no interruption when the charger is plugged in or out. Keep-awake sessions (timed, or while an app runs or a display is connected). Fail-safes: battery limit, heat, sleep when the lid is shut with no display, and a watchdog if the app dies |
| Slap | Slap the Mac for sounds; single/double/triple slap actions |
| Knock Codes | Gentle knock patterns ("2 1", "3 1"…) run actions |
| Hinge | Live angle overlay, two-way screen fade, creak sound, lid flick action, break and screen-angle reminders |
| Alive | Seven ways for panels to arrive and leave, with strength and speed |
| Live Wallpaper | Moving scenes behind the desktop icons, one per screen if you like, changing by themselves if you want |
| Ring Light | Light from the edges of the screen, for calls and dark rooms |
| Look | Colours, shape, corners, brightness, contrast and lettering of Tactile, and Alive |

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
| Charging | Low battery alert in the notch, charge limit from 20 to 100%, full once, full by a set time, run down, heat pause, menu bar battery |
| Ports & Cables | Top-down port visualizer, cable inspector (lanes, active/optical, orientation), live transfer per external drive |
| Power & Thermals | Charger checker, battery + power history charts, SoC/battery/SSD temperatures, fan speeds, heat alerts |
| Stats | Processor per core, memory, graphics, network, disk, heat, and the apps using them |
| Fans | Your own curve, a steady speed, full, or macOS |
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

For charge limits below 80%, click **Allow…** on the Charging page once. It adds `/etc/sudoers.d/tactile-charge`, which lets Tactile write only the two values macOS keeps its charge limit in. **Remove** deletes it.

For fan control, click **Allow…** on the Fans page once. It installs a small helper, `/Library/PrivilegedHelperTools/local.tactile.fan`, and `/etc/sudoers.d/tactile-fan`, which lets Tactile start only that helper. All it can do is set fan speeds.

Then grant Accessibility (and any other permission a feature asks for) on the **Permissions** page.

### New versions
From 1.4.0, Tactile asks GitHub once a day whether there is a newer version and shows **Update** or **Later**. Nothing is installed until you click Update, and only a file with the right digest, signed by the same developer, is accepted. Turn the check off in **General**.

## Build
    ./scripts/build.sh          # builds, signs, installs ~/Applications/Tactile.app
    ./scripts/make_dmg.sh 1.0.0 # also packages dist/Tactile-1.0.0.dmg

Diagnostics: `--featuretest` (launcher, window switcher, charge rules and equaliser checks; changes nothing), `--switchertest PID` (moves the three windows of a test app), `--chargetest` (sets the charge limit to 80% for a second and puts it back), `--sensortest` (reads every sensor), `--awaketest` (closed-lid mode checks), `--mousetest` (scroll handling checks), `--utilitytest DIR` (clipboard, stats and tweaks checks), `--windowtest DIR` (window snapping on a test window), `--screenshots DIR --onboarding-only`, `--tour` (open the welcome tour again), `--screenshots DIR` (the README images), `--render-all DIR` (offscreen renders), `--probe 10`, `--selftest`, `--storagetest DIR` (scanner and moving rules on made-up files), `--storagescan DIR` (time a scan), `--widgets DIR` (draw every Mac widget).

Config: `~/Library/Application Support/Tactile/config.json` (new settings merge over defaults). Power history: `power-history.json` next to it. Alarm photos: `~/Pictures/Tactile Alarm`.

## Design
Tactile's look is **glass over aluminium**: machined surfaces, clear glass with a bright top edge, and a dawn behind it (tangerine, amber, cream and sky), with giant type, few words and spring motion. Four rules:

1. **Feel first.** Every tool answers to touch: a finger, a slap, a hinge. Haptics confirm what your eyes don't need to.
2. **Quiet until needed.** Nothing on screen until you ask for it, then it appears where your hands already are.
3. **Yours, and only yours.** No accounts and no analytics. What Tactile reads stays on your Mac. It fetches album artwork while Spotify is playing, and asks GitHub once a day for a new version, which you can turn off.
4. **Always reversible.** Every switch turns off cleanly and puts macOS back exactly how it was.

The website's sources are in `web/` (TypeScript, three.js, Lenis; `npm install && npm run build`, which checks the types first), built into `site/` and served at [tactile.chanraksa.com](https://tactile.chanraksa.com).

## How the code is laid out
```
Sources/Tactile/
  App/        start-up, the main window, the menu bar, onboarding, settings
  Models/     the saved settings and the shapes that can be drawn
  Services/   what talks to the Mac: sensors, multitouch, sound, light, keys, now playing
  Features/   one folder per area: Launcher, Power, Mixer, Trackpad, Lid, Desk, Notch, Storage, Devices, Widgets, Alive, Symbiote, Wallpaper, RingLight, Stats, Look, Agents, Updates
  UI/         the look they all share, and the panels that float over the desktop
  Testing/    the self-test and the screenshot tools
Sources/CSound          the mixer's audio thread
Sources/TactileFan      the small helper that sets fan speeds
Sources/TactileKit      shared by the app and its widgets
Sources/TactileWidgets  the widgets on the Mac's desktop
web/src/
  models/     the types everything else is written against
  scene/      the 3D stage, the MacBook and what its screen shows
  content/    the film, the 35 tools, the notch
  audio/      every sound, made in the browser
```

## Contributing
`main` is protected: changes arrive through a pull request with one approval, and it can't be force-pushed or deleted. Branch off, open a pull request into `main`, and say how you checked it on a real MacBook.

## Good to know
- A Mac kept awake with its lid shut still makes heat. Don't put it in a bag like that.
- The trackpad and some sensors are read through interfaces Apple doesn't document, so a macOS update can break a tool until Tactile is updated.
- Tactile is independent. Mac, MacBook and macOS are trademarks of Apple Inc., which has not made or endorsed it.

## License
[MIT](LICENSE). The website uses three.js and Lenis (MIT) and the Archivo typeface (SIL Open Font License).
