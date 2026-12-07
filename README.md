# MouseJiggler

A tiny macOS menu bar app that keeps your Mac awake by gently jiggling the mouse cursor whenever you've been idle — no caffeinate commands, no system settings changes.

The cursor moves a few pixels and returns immediately, so the jiggle is barely visible. It only fires when you haven't touched the mouse or keyboard for at least 5 seconds, so it never fights your own movement.

## Features

- Lives in the menu bar — toggle on/off with one click
- Configurable interval (5–600 seconds) and jiggle distance (1–500 pixels)
- Skips jiggles while you're actively using the mouse or keyboard
- Settings persist across launches
- Guides you through granting the required Accessibility permission

## Requirements

- macOS 14 (Sonoma) or later
- Xcode to build from source

## Installation

Clone the repository:

```sh
git clone https://github.com/dunamis1974/MouseJiggler.git
cd MouseJiggler
```

### Option A: Xcode

Open `MouseJiggler.xcodeproj` in Xcode, select the **MouseJiggler** scheme, and press **⌘R** to build and run.

### Option B: Command line

```sh
xcodebuild -project MouseJiggler.xcodeproj -scheme MouseJiggler -configuration Release -derivedDataPath build
open build/Build/Products/Release/MouseJiggler.app
```

To keep it around, drag `MouseJiggler.app` into your Applications folder.

### Grant Accessibility permission

On first launch, macOS will ask for Accessibility access — MouseJiggler needs it to move the cursor. If the prompt doesn't appear, open **System Settings → Privacy & Security → Accessibility** and enable **MouseJiggler** (the app's settings window has a shortcut button).

## Usage

Click the mouse icon in the menu bar:

- **Enabled** — start/stop jiggling
- **Every N seconds** — how often to jiggle while idle
- **Distance** — how far the cursor moves
- **Quit MouseJiggler** — exit the app

## License

MIT — free to use, modify, and distribute. See [LICENSE](LICENSE).
