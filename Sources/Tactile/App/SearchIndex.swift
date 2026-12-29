// Written by scripts/make_search_index.py. Don't change it by hand.

extension SettingIndex {
    /// page, kind (c a control, s a section, n words around them), section, name
    static let written = #"""
desk	s	Keyboard look	Keyboard look
desk	c	Keyboard look	Keyboard type
desk	c	Keyboard look	With numbers
desk	c	Keyboard look	Keyboard size
desk	s	Keycaps	Keycaps
desk	c	Keycaps	Keys
desk	c	Keycaps	Other keys
desk	c	Keycaps	Esc and return
desk	c	Keycaps	Case
desk	c	Keycaps	Letters on the keys
desk	c	Keycaps	Knob
desk	c	Keycaps	Light under the keys
desk	s	Mouse look	Mouse look
desk	c	Mouse look	Mouse shape
desk	c	Mouse look	Main colour
desk	c	Mouse look	Wheel, ball and light
desk	s	Monitor look	Monitor look
desk	c	Monitor look	Back and stand
desk	c	Monitor look	Front frame
desk	c	Monitor look	Frame width
desk	c	Monitor look	Curve
desk	c	Monitor look	Stand
desk	c	Monitor look	Light bar on top
desk	s	Look	Look
desk	c	Look	Shape
desk	s	On the desk	On the desk
desk	c	On the desk	Show it on the desk
desk	c	On the desk	Keep it there while it is away
desk	c	On the desk	Turn
desk	c	On the desk	Back to its usual place
desk	c	On the desk	First seen
desk	c	On the desk	Look as it comes
desk	c	On the desk	Forget this device
desk	s	Desk top	Desk top
desk	c	Desk top	Desk colour
desk	s	Mouse pad and mat	Mouse pad and mat
desk	c	Mouse pad and mat	Mat size
desk	n	Mouse pad and mat	Whole desk
desk	n	Mouse pad and mat	Mouse only
desk	c	Mouse pad and mat	Mat colour
desk	c	Mouse pad and mat	Choose a picture…
desk	c		Live wallpaper of this desk
desk	c		Screen saver of this desk
desk	c		Size
desk	c		Take it off the desk
desk	n		Pick a sticker
desk	s	More stickers	More stickers
desk	c	More stickers	Emoji
desk	c	More stickers	Stick it on
desk	c	More stickers	Your words
desk	c	More stickers	Stick them on
desk	c	More stickers	Your own picture…
desk	s	This sticker	This sticker
desk	c	This sticker	To the front
desk	c	This sticker	Peel it off
timer	s	Timer	Timer
timer	c	Timer	Count down with taps on the trackpad
timer	c	Timer	Play my focus sounds
timer	c	Timer	The key lights breathe slowly
timer	s	Breaks & posture	Breaks & posture
timer	c	Breaks & posture	Remind me to take breaks
timer	c	Breaks & posture	After
timer	c	Breaks & posture	Tell me when I slouch
timer	c	Breaks & posture	Your good posture
timer	c	Breaks & posture	Set it with the camera…
timer	c	Breaks & posture	Tell me when the screen angle is uncomfortable
timer	s	Metronome	Metronome
timer	c	Metronome	Tempo
timer	c	Metronome	Beats per bar
timer	c	Metronome	Audible click
guardian	n	Theft alarm	Last trigger
guardian	c	Theft alarm	Arm now
guardian	c	Theft alarm	Disarm…
guardian	c	Theft alarm	Arm automatically when the screen locks
guardian	c	Theft alarm	Also trigger when the charger is unplugged
guardian	c	Theft alarm	Take a camera photo when triggered
guardian	c	Theft alarm	Allow the alarm (needed for auto-arm)
guardian	n	Theft alarm	Closing the lid stops the alarm.
guardian	c	On the move	Lock when the Mac is carried around open
guardian	c	When I walk away	Notice when I walk away
guardian	c	When I walk away	When I'm away
guardian	c	When I walk away	After
guardian	c	When my device leaves	Lock the Mac when this device leaves
guardian	c	When my device leaves	Device
guardian	c	When my device leaves	Lock below
guardian	c	When my device leaves	Signal now
guardian	s	Theft alarm	Theft alarm
guardian	s	On the move	On the move
guardian	s	When I walk away	When I walk away
guardian	s	When my device leaves	When my device leaves
heat	c		Warn in the notch when the Mac runs hot
heat	c		All
controlPad	n		Tactile needs Accessibility access for the hold key.
controlPad	c		Open Settings
controlPad	c		Enable the control pad
controlPad	c		Hold key
controlPad	c		Hold delay
controlPad	c		Freeze the cursor while active
controlPad	c		Hide the cursor while active
controlPad	c		Overlay position
controlPad	c		Haptic feedback
controlPad	c		Also use external Magic Trackpads
controlPad	c		Overlay size
controlPad	c		Accessibility
controlPad	c		Trackpads found
controlPad	c		Slider sensitivity
controlPad	c		Edge thickness
controlPad	c		Columns
controlPad	c		Rows
controlPad	s	Row	Row
launcher	c		Launcher
launcher	c		Shortcut
launcher	c		Find files
launcher	c		What you pick moves up
launcher	c		Forget
launcher	c	Links	Keyword
launcher	c	Links	Name
launcher	c	Links	Address
launcher	n	Links	Add link
launcher	n	Links	{query} is what you type after the keyword.
launcher	c	Snippets	Text
launcher	n	Snippets	Add snippet
launcher	n	Snippets	{date}, {time} and {clipboard} are filled in.
launcher	s	Links	Links
launcher	s	Snippets	Snippets
mixer	c		Equaliser
mixer	n		Let Tactile change the sound
mixer	n		macOS calls this recording system audio. Nothing is recorded.
mixer	n	Apps	Play something and the app shows up here.
mixer	n	Apps	Same as the Mac
mixer	c	Apps	Plays on
mixer	n	Apps	Not connected
mixer	c	Apps	Reset
mixer	s	Apps	Apps
wallpaper	c		Screen
wallpaper	n		Every screen
wallpaper	c		Choose a video…
wallpaper	c		Arrange it
wallpaper	c		Choose a picture…
wallpaper	s	Screen saver	Screen saver
wallpaper	c	Screen saver	Play it when nobody uses the Mac
wallpaper	c	Screen saver	Start after
wallpaper	c	Screen saver	Screen saver scene
wallpaper	c	Screen saver	Show the time
wallpaper	c	Screen saver	Try the screen saver
wallpaper	c		Follow the pointer
wallpaper	c		React to clicks on the desktop
wallpaper	c		Open Settings
wallpaper	n		Windows jump aside?
wallpaper	c		Colours
wallpaper	c		Colour
wallpaper	c		Dim
wallpaper	c		Change by itself
wallpaper	n		Every 10 minutes
wallpaper	n		Every hour
wallpaper	n		Every day
wallpaper	c		Detail
wallpaper	c		Smoothness
wallpaper	c		Pause on battery
ring	s	Light	Light
ring	c	Light	Colour
ring	c	Light	Warmth
ring	c	Light	Second colour
ring	c	Light	Brightness
ring	c	Light	Movement
ring	s	Shape	Shape
ring	c	Shape	Shape
ring	c	Shape	Corners
ring	c	Shape	Size
ring	c	Shape	Thickness
ring	c	Shape	Softness
ring	c	Shape	Darken the rest
ring	c		Screen
ring	n		Main screen
ring	n		Every screen
ring	c		Screen at full brightness while it's on
ring	c		Extra bright
ring	c		Make way for the pointer
ring	c		Turn on with the camera
ring	c		Show me in the middle
stats	c		Sort
stats	n		Measuring…
stats	c		Quit
stats	c		Force Quit
stats	c		Show in Finder
stats	n		Tell me when
stats	c		Memory is almost full
stats	c		Menu bar stats
fans	n		This Mac has no fans
fans	n		Let Tactile set the fans
fans	n		Asks for your password once. macOS takes the fans back whenever Tactile quits.
fans	c		Fans
fans	c		Follow
fans	n		Average heat
fans	n		Hottest spot
fans	n		Start from
fans	c		Calm
fans	c		Cool
fans	c		Only on the charger
fans	c	Fan music	A note lasts
fans	s	Fan music	Fan music
fans	c		Remove the fan helper
look	c		Colour
look	n		Surprise
look	c	Shape	Corners
look	c	Alive	Strength
look	c	Alive	Speed
look	n	Alive	Resting while Reduce Motion is on.
look	s	Alive	Alive
look	s	Light	Light
look	s	Details	Details
look	c	Details	Big letters
look	c	Details	One colour for every tool
look	c	Details	Back to Tactile's own look
look	s	Shape	Shape
switcher	c		Switcher
switcher	c		Shortcut
switcher	c		Show a picture of each window
switcher	c		Needs Screen Recording
switcher	c	Show	Minimised windows
switcher	c	Show	Windows of hidden apps
switcher	c	Show	Full screen windows
switcher	c	Show	Windows on other Spaces
switcher	c	Several screens	Open on
switcher	c	Several screens	Only windows on that screen
switcher	c	Several screens	Bring the window to that screen
switcher	s	Show	Show
switcher	s	Several screens	Several screens
charge	c		Charge limit
charge	n		Charge to 100% once
charge	s	Low battery	Low battery
charge	c	Low battery	Alert me when the battery is low
charge	c	Low battery	Message
charge	n	Low battery	Battery is low
charge	c	Low battery	Stay beside the notch until I plug in
charge	c	Low battery	Remind me again
charge	n	Low battery	Every 1%
charge	n	Low battery	Every 2%
charge	n	Low battery	Every 5%
charge	c	Low battery	Sound
charge	c	Low battery	Tap the trackpad like a heartbeat
charge	n		Limits below 80%
charge	c		Be full in the morning
charge	c		Ready by
charge	c		Pause charging when the battery is hot
charge	c		Pause at
charge	c		Tell me when it's charged
mouse	c	Mouse wheel	Reverse vertical scrolling
mouse	c	Mouse wheel	Reverse horizontal scrolling
mouse	c	Mouse wheel	Scrolling
mouse	c	Mouse wheel	Distance per notch
mouse	c	Mouse wheel	Glide
mouse	c	Mouse wheel	Lines per notch
mouse	c	Mouse wheel	Pixels per notch
mouse	c	Holding a key while scrolling	Also apply to trackpad scrolling
mouse	c	Pointer (mice)	Acceleration
mouse	c	Pointer (mice)	Speed
mouse	c	Buttons	Back and forward buttons work everywhere
mouse	c	Buttons	In these apps
mouse	c	Buttons	Hold the middle button and move to scroll
mouse	c	Buttons	Ignore double clicks faster than
mouse	c	Exceptions	Leave these apps alone
mouse	n	Exceptions	e.g. a game
mouse	c	Exceptions	Mouse & scroll tweaks
mouse	n		Last scroll
mouse	s	Mouse wheel	Mouse wheel
mouse	s	Trackpad & Magic Mouse	Trackpad & Magic Mouse
mouse	s	Holding a key while scrolling	Holding a key while scrolling
mouse	s	Pointer (mice)	Pointer (mice)
mouse	s	Buttons	Buttons
mouse	s	Exceptions	Exceptions
clipboard	c	Settings	Keep clipboard history
clipboard	c	Settings	Shortcut
clipboard	c	Settings	Paste right away when I pick an item
clipboard	c	Settings	Keep images
clipboard	c	Settings	Keep copied files
clipboard	c	Settings	Remember
clipboard	c	Settings	Never record from
clipboard	c	History	Search
clipboard	c	History	Clear history (keeps pinned)
clipboard	s	Settings	Settings
clipboard	s	History	History
menuBar	c	System stats in the menu bar	Style
menuBar	c	System stats in the menu bar	Colour
menuBar	c	System stats in the menu bar	All in one item
menuBar	c	System stats in the menu bar	Update every
menuBar	c	Tidy the menu bar	Hide menu bar icons behind an arrow
menuBar	c	Tidy the menu bar	Hide again after
menuBar	n	Tidy the menu bar	Hold ⌘ and drag icons to the left of the divider to hide them.
menuBar	s	Tactile widgets	Tactile widgets
menuBar	s	System stats in the menu bar	System stats in the menu bar
menuBar	s	Tidy the menu bar	Tidy the menu bar
storage	c		Keep
storage	n		Everything goes to the Trash, and you can put it back.
storage	c		Back to storage
storage	c		Review the bin
storage	c		Show in Finder
storage	n		Swipe to clean
storage	c		Review
storage	n		Mail, Messages, Photos and app containers are not counted. They need Full Disk Access.
storage	c		Show the
storage	n		The scan only reads. macOS may ask for access to a few folders.
storage	n		Empty the Trash to get the space.
storage	c		Put back
storage	c		Open Trash
tweaks	c		Restart
tweaks	c		Switch Spaces with a quick fade
tweaks	c		Open Reduce Motion…
tweaks	n		Reopen your apps to see it.
tweaks	c		Turn all speed-ups off
tweaks	c		Taps and textures for every gesture
tweaks	c		Haptics
windows	c	Snapping	Show snap layouts when dragging a window to the top
windows	c	Snapping	Snap to screen edges and corners while dragging
windows	c	Snapping	Offer other windows to fill the rest of the layout
windows	c	Snapping	Dragging a snapped window away restores its size
windows	c	Snapping	Gap between windows
windows	c	Shortcuts	Keyboard shortcuts
windows	c	Shortcuts	Pressing a half again moves on to the next screen
windows	c	Shortcuts	Pressing a half again cycles ½ → ⅔ → ⅓
windows	s	Dock previews	Dock previews
windows	c	Dock previews	Show an app's windows over its Dock icon
windows	c	Dock previews	After
windows	c	Dock previews	Allow Screen Recording to see pictures
windows	c	Green button	The green button fills the screen
windows	s	Green button	Green button
windows	c		Open Desktop & Dock settings…
windows	s	Snapping	Snapping
windows	s	Shortcuts	Shortcuts
notch	c		Enable the notch
notch	c		Open when the pointer hovers over it
notch	c		Hover delay
notch	c		Close delay
notch	c		Animation speed
notch	c		Haptic tick on hover and open
notch	c		Show a virtual notch on displays without one
notch	c		Swipe sideways to change tabs
notch	c		Open the notch now
notch	c		Show it on
notch	n		Surprise
notch	n		Now playing
notch	s	Size	Size
notch	c	Size	Width when closed
notch	c	Size	Width when open
notch	c	Size	Height when open
notch	c	Tabs	Move left
notch	c	Tabs	Move right
notch	n	Tabs	Add a tab
notch	c	Tabs	Start over
notch	s	My buttons	My buttons
notch	n	My buttons	Add a button
notch	s	Tabs	Tabs
notch	c	AI agents	Watch AI agents
notch	c	AI agents	Show them beside the closed notch
notch	c	AI agents	Tell me when one is done or needs me
notch	c	AI agents	With a tap on the trackpad
notch	c	AI agents	Show what they are doing
notch	s	AI agents	AI agents
notch	s	Beside the closed notch	Beside the closed notch
notch	c	Beside the closed notch	Left
notch	c	Beside the closed notch	Right
notch	s	Live activities (closed notch)	Live activities (closed notch)
notch	c	Live activities (closed notch)	Now playing: artwork & visualizer
notch	c	Live activities (closed notch)	Visualizer follows the real audio (asks for audio capture permission)
notch	c	Live activities (closed notch)	Volume, brightness & keyboard light HUD
notch	c	Live activities (closed notch)	Charger plugged in / unplugged
notch	c	Live activities (closed notch)	Slap reactions
notch	c	Live activities (closed notch)	Ports: devices connected / removed
notch	c	Live activities (closed notch)	Bluetooth devices with battery levels
notch	c	Live activities (closed notch)	Disk activity light
notch	c	Open notch	Network speed in the header
notch	s	Open notch	Open notch
awake	c	Closed-lid mode	Keep running when I close the lid
awake	c	Closed-lid mode	Active
awake	c	Closed-lid mode	Lid closed with no display
awake	c	Keep awake	Keep the display on too
awake	c	Keep awake	Keep running with the lid closed during a session
awake	c	Keep awake	Keep awake while an external display is connected
awake	c	Keep awake	Keep awake while these apps run
awake	n	Keep awake	e.g. Xcode, Transmission
awake	c	Safety	On battery, allow sleep at
awake	c	Safety	Allow sleep if the Mac gets hot with the lid closed
awake	c	Safety	Turn the built-in screen off as the lid closes
awake	c	Setup	Helper
awake	c	Setup	Install…
awake	n	Setup	Sleep is already turned off on this Mac. Tactile leaves that setting alone.
awake	n	Setup	Lets Tactile run two commands without a password: pmset disablesleep 1 and 0.
awake	s	Closed-lid mode	Closed-lid mode
awake	s	Keep awake	Keep awake
awake	s	Safety	Safety
awake	s	Setup	Setup
slap	c		Test slap
slap	n		Accelerometer (last 10 s)
slap	c		Detect slaps
slap	c		Sensor
slap	c		Sensitivity
slap	c		Ignore while typing or clicking
slap	s	Slap sound	Slap sound
slap	c	Slap sound	Sound
slap	c	Slap sound	Volume
slap	c	Slap sound	Louder for harder slaps
slap	c	Slap sound	Combo announcer (double, triple…)
slap	c	Slap sound	Open my sounds folder
slap	c	Slap actions	Single slap
slap	c	Slap actions	Double slap
slap	c	Slap actions	Triple slap
slap	c	Slap actions	Combo window
slap	s	Slap feedback	Slap feedback
slap	c	Slap feedback	Trackpad haptic
slap	c	Slap feedback	Flash the screen
slap	c	Knock codes	Listen for knock codes
slap	c	Knock codes	Pattern
slap	c	Knock codes	Add code
slap	n	Knock codes	“2 1” is knock-knock, pause, knock.
slap	s	Knock codes	Knock codes
slap	s	Slap actions	Slap actions
hinge	c	Overlay & fade	Show the angle on screen while the lid moves
hinge	c	Overlay & fade	Fade the screen as the lid closes (and back in as it opens)
hinge	c	Overlay & fade	Start fading below
hinge	c	Overlay & fade	Fully faded at
hinge	c	Overlay & fade	Pause music when the lid is nearly closed, resume on open
hinge	c	Lid as a control	Creaky hinge sound
hinge	c	Lid as a control	Creak volume
hinge	c	Lid as a control	Lid flick (close & reopen quickly)
hinge	s	Overlay & fade	Overlay & fade
hinge	s	Lid as a control	Lid as a control
motion	n		Seismograph
motion	n		Sensor key held
motion	c	Tilt & lid dial	Enable motion controls
motion	c	Tilt & lid dial	Sensor key
motion	c	Tilt & lid dial	Hold the key and tilt the Mac to scroll
motion	c	Tilt & lid dial	Tilt sensitivity
motion	c	Tilt & lid dial	Hold the key and move the lid as a dial
motion	c	Tilt & lid dial	Lid dial controls
motion	n	Tilt & lid dial	Hold the sensor key, then tilt or move the lid.
motion	c	Where is the Mac?	Tell me when the Mac moves between desk and lap
motion	s	Tilt & lid dial	Tilt & lid dial
motion	s	Where is the Mac?	Where is the Mac?
light	c		Use the ambient light sensor
light	n		No ambient light sensor found
light	c	Automatic Dark Mode	Switch Dark Mode with the room's light
light	c	Automatic Dark Mode	Dark below
light	c	Automatic Dark Mode	Light above
light	c	Wave gesture	Cover the sensor with your hand to trigger an action
light	c	Wave gesture	Wave action
light	s	Automatic Dark Mode	Automatic Dark Mode
light	s	Wave gesture	Wave gesture
force	n		Start capture to use the trackpad here
force	n		The pointer freezes and clicks are blocked until you press Esc.
force	c		Start capture
force	n		Capturing the trackpad — press Esc to stop
force	c		Zero (tare)
force	n		Keep a finger on the pad.
force	c		Clear
force	c		Export PNG…
force	c		Stop (Esc)
sound	n		Microphone (last 7 s)
sound	n		Playing on this Mac
sound	n	Sound commands	Microphone access is off for Tactile
sound	c	Sound commands	Listen in the background for claps and whistles
sound	c	Sound commands	Double clap
sound	c	Sound commands	Double clap does
sound	c	Sound commands	Whistle (hold a note for half a second)
sound	c	Sound commands	Whistle does
sound	c	Visualizer	Notch visualizer follows the real audio
sound	c	Visualizer	System audio
sound	s	Sound commands	Sound commands
sound	s	Visualizer	Visualizer
camera	n		Camera access is off for Tactile
camera	c		Calibrate posture (sit up straight)
camera	s	Hand gestures	Hand gestures
camera	c	Hand gestures	Recognize hand gestures
camera	c	Hand gestures	Open palm ✋
camera	c	Hand gestures	Peace sign ✌️
haptics	c		Feel the time
haptics	c		Feel gestures, clicks and textures
haptics	c	Texture while you move	Strength
haptics	c	Texture while you move	Also while scrolling with two fingers
haptics	s	Gestures	Gestures
haptics	c	Gestures	Scroll tick spacing
haptics	c	Gestures	Swipe before it taps
haptics	c	Draw your own	Pattern
haptics	c	Draw your own	Clear
haptics	s	Texture while you move	Texture while you move
haptics	s	Draw your own	Draw your own
haptics	c	Haptic Morse	Text
haptics	c	Haptic Morse	Tap it out
haptics	c	Haptic Morse	Also beep while tapping
haptics	s	Haptic Morse	Haptic Morse
ports	n		Cable inspector
ports	n		Live transfer
ports	c		Announce devices in the notch when plugged / unplugged
ports	c		Open this page when something is plugged in
ports	n		Active lanes
ports	n		Port supports
power	c	History	Range
power	n	History	Collecting… a point is recorded every minute.
power	n	History	80% (optimized charging)
power	s	Recording	Recording
power	c	Recording	Record battery and power history
power	s	History	History
bluetooth	c	Paired devices	Refresh battery levels
bluetooth	c	Lost AirPods	Sound
bluetooth	n	Lost AirPods	Nothing heard yet. They have to be awake: out of the case, or with its lid open.
bluetooth	s	Lost AirPods	Lost AirPods
bluetooth	s	Paired devices	Paired devices
network	n		macOS only reveals the Wi‑Fi network name to apps with Location access.
network	c	Signal walk	Spot name
network	n	Signal walk	e.g. Kitchen
network	c	Signal walk	Clear spots
network	c	Places	Network name
network	c	Places	Add a place
network	c	Who's on my Wi‑Fi	Tell me when someone new joins
network	n	What is this app sending?	Listening…
network	n	What is this app sending?	Not connected to anything right now
network	s	Who's on my Wi‑Fi	Who's on my Wi‑Fi
network	s	What is this app sending?	What is this app sending?
network	s	Signal walk	Signal walk
network	s	Places	Places
disks	s	Drives	Drives
disks	n	Drives	on USB-C
disks	s	Eject everything	Eject everything
disks	c	Eject everything	Eject all
disks	c	Eject everything	When I close the lid
disks	c	Eject everything	Before the Mac sleeps
disks	n	Drive doctor	Built-in drive, life left
disks	c	Drive doctor	Speed
disks	s	Drive doctor	Drive doctor
general	c		Launch Tactile at login
general	c		Reveal config file
general	c		Reload config
general	c		Reset everything to defaults
general	s	Updates	Updates
general	c	Updates	Look for new versions
general	c	Updates	Tactile
general	n	Updates	Not installed. Get it from the page.
general	c	Updates	Update
general	c	Updates	Later
general	n	Updates	No answer
general	c	Updates	Check now
general	s	About	About
general	c	About	Accelerometer
general	c	About	Gyroscope
general	c	About	Lid angle sensor
general	c	About	Ambient light sensor
general	c	About	Trackpads
general	c	About	Sensors streaming now
permissions	c		Request
permissions	c		Settings
info	c		Source code
info	s	Good to know	Good to know
info	s	Your data	Your data
info	s	Names	Names
info	n	Names	Mac, MacBook, AirPods and macOS are trademarks of Apple Inc. Tactile is not made or approved by Apple. Other names belong to their owners.
info	s	Licence	Licence
info	n	Licence	MIT License
capture	s	Screenshots	Screenshots
capture	c	Screenshots	Copy every screenshot
capture	c	Screenshots	Save Tactile's in Pictures › Tactile
capture	s	Colours	Colours
capture	c	Colours	Copy colours as
capture	c	Colours	Clear
capture	s	Ruler	Ruler
capture	c	Ruler	Show the ruler
capture	s	Shortcuts	Shortcuts
capture	c	Shortcuts	Use these shortcuts everywhere
monitors	c		Brightness
monitors	c		Volume
monitors	s	Keys	Keys
monitors	c	Keys	Brightness keys work on the monitor the pointer is on
monitors	c	Keys	Volume keys too, when macOS can't
monitors	c	Keys	Move every monitor together
monitors	c	Keys	Look for monitors again
monitors	c	Extra bright	Extra bright
monitors	c	Extra bright	How much
monitors	c	Extra bright	On battery too
monitors	s	Extra bright	Extra bright
prompter	n		Read without looking away
prompter	s	Script	Script
prompter	c	Script	Length
prompter	s	Roll	Roll
prompter	c	Roll	Speed
prompter	c	Roll	Only while I speak
prompter	c	Roll	Letters
prompter	c	Roll	Width
prompter	c	Roll	Height
prompter	c		Hide it from screen sharing and recordings
prompter	c		Mirrored, for a glass prompter
keyboard	s	Typing sounds	Typing sounds
keyboard	c	Typing sounds	Every key makes a sound
keyboard	c	Typing sounds	Volume
keyboard	c	Typing sounds	Also when a key comes up
keyboard	c	Typing sounds	Quiet while the microphone is on
keyboard	s	Key light show	Key light show
keyboard	c	Key light show	The key lights play along while you type
keyboard	c	Key light show	Style
keyboard	c	Keyboard backlight	Flash on events (slaps, ports, devices, notifications from Tactile)
keyboard	c	Keyboard backlight	Pulse to the music (uses system audio capture)
keyboard	c	Keyboard backlight	Test flash
keyboard	s	Hold ⌘Q to quit	Hold ⌘Q to quit
keyboard	c	Hold ⌘Q to quit	Quit only when ⌘Q is held
keyboard	c	Hold ⌘Q to quit	Hold for
keyboard	c	Hold ⌘Q to quit	Not for
keyboard	n	Hold ⌘Q to quit	Finder, Notes
keyboard	s	Show my keys	Show my keys
keyboard	c	Show my keys	Show what I press at the bottom of the screen
keyboard	c	Show my keys	Only shortcuts
keyboard	s	On-screen keyboard	On-screen keyboard
keyboard	c	On-screen keyboard	Show the keyboard
keyboard	c	On-screen keyboard	Keys
keyboard	c	On-screen keyboard	Flat to 3D
keyboard	c	On-screen keyboard	Size
keyboard	s	Typing force	Typing force
keyboard	c	Typing force	Feel how hard I type
keyboard	c	Typing force	Tell me to relax over
keyboard	n	Typing force	This Mac has no motion sensor.
keyboard	s	Keyboard backlight	Keyboard backlight
voice	s	Dictation	Dictation
voice	c	Dictation	Dictate while a key is held
voice	c	Dictation	Key
voice	c	Dictation	Language
voice	n	Dictation	Same as the Mac
voice	c	Dictation	Add punctuation
voice	c	Voice changer	How much
voice	c	Voice changer	Change my voice in calls
voice	c	Voice changer	Tactile microphone
voice	c	Voice changer	Install…
voice	n	Voice changer	Choose “Tactile Microphone” in your call.
voice	s	Voice changer	Voice changer
ambience	c		All together
ambience	c		Play during the focus timer
scanner	c		Take it
scanner	c		Take it by itself
scanner	c		Stop the camera
scanner	c		Scan paper
scanner	c		Upload
scanner	c		Read a code
scanner	c		Code on the screen
scanner	s	Codes from	Codes from
scanner	c	Codes from	Copy
scanner	c		Ink
scanner	n		Nothing scanned yet
scanner	c		Save as PDF…
scanner	c		Copy the text
scanner	c		Start over
convert	n		Choose files instead of dropping them
convert	c		Quality
convert	c		Longest side of pictures
convert	n		As it is
uninstall	c		Move to Trash
uninstall	n		Remove an app and all it left
uninstall	c		Put back
uninstall	s	Look it over	Look it over
uninstall	n	Look it over	It left nothing else
uninstall	c		Find
uninstall	n		Find an app
uninstall	c		Sort
uninstall	n		Not used
lock	c		Add an app
lock	c		Lock these apps
lock	c		Lock again after
lock	c		The secret squeeze unlocks too
lock	n		Keeps curious people out. It does not encrypt anything.
privacy	c		Show who really has it
privacy	n		Give Tactile Full Disk Access for that
privacy	c		Change…
privacy	n		last opened
privacy	n		no longer here
body	n		beats a minute
body	s	Drop log	Drop log
body	c	Drop log	Write down bumps and falls
body	c	Drop log	From
body	n	Drop log	No bumps. Well done.
body	c	Drop log	Clear the log
body	s	Bumpy ride	Bumpy ride
body	c	Bumpy ride	Notice when I'm on a bus or a train
body	c	Bumpy ride	Make everything bigger
body	c	Bumpy ride	Slow the pointer down
fingers	c	Secret squeeze	Secret squeeze
fingers	c	Secret squeeze	It opens
fingers	c	Secret squeeze	It also unlocks locked apps
fingers	c	Secret squeeze	Open the secret note
fingers	s	Handwriting to text	Handwriting to text
fingers	c	Handwriting to text	Write with a finger
fingers	c	Handwriting to text	Type it after
fingers	s	App wheel	App wheel
fingers	c	App wheel	Rest five fingers to open the wheel
fingers	c	App wheel	Choose apps…
fingers	c	App wheel	Use the Dock
fingers	s	Haptic compass	Haptic compass
fingers	c	Haptic compass	Tick when a window lines up while I drag it
fingers	c	Haptic compass	Show the line
fingers	s	Secret squeeze	Secret squeeze
face	c		I'm at 50 cm
face	s	Eye distance	Eye distance
face	c	Eye distance	Tell me when I sit too close
face	c	Eye distance	Closest
face	s	Someone's behind you	Someone's behind you
face	c	Someone's behind you	Warn me when a second face looks at the screen
face	c	Someone's behind you	Blur the screen until they're gone
face	n	Someone's behind you	Someone's there
face	s	Head pointer	Head pointer
face	c	Head pointer	Click
face	c	Head pointer	Speed
face	s	Air drawing	Air drawing
face	c	Air drawing	Ink
face	c	Air drawing	Width
face	c	Head control	Read my head through my headphones
face	c	Head control	Nod
face	c	Head control	Shake
face	c	Head control	Tilt my head to scroll
face	c	Head control	Headphones
face	s	Head control	Head control
booth	n		Four pictures, one strip
booth	c		Open the booth
booth	c		My strips
booth	s	Photo booth	Photo booth
booth	c	Photo booth	Look
booth	c	Photo booth	Turn the ring light on
booth	c	Photo booth	Print the date
booth	c	Face time-lapse	Take a picture of my face every day
booth	c	Face time-lapse	Not before
booth	c	Face time-lapse	Take today's
booth	c	Face time-lapse	Remove this one
booth	c	Face time-lapse	Take the first one now
booth	s	Face time-lapse	Face time-lapse
games	s	Notch pet	Notch pet
games	c	Notch pet	Keep a pet in the notch
games	c	Notch pet	Name
games	s	Games	Games
games	n	Games	Rock Paper Scissors
games	n	Games	Your hand in front of the camera.
weather	c		Weather on my desktop
weather	c		How much
weather	c		Let it pile up on windows
weather	c		The same as outside
weather	n		Sends your rough place to a weather service.
wrapped	n		Tactile Wrapped
wrapped	n		Busiest at
wrapped	n		Your year so far
wrapped	c		Copy
wrapped	c		Save…
wrapped	s	Achievements	Achievements
wrapped	c		Keep count
wrapped	c		Count key presses too
wrapped	c		Tell me about new achievements
wrapped	c		Forget everything
"""#
}
