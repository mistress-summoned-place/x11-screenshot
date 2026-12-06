# x11-desktop-apps_screenshot

A lightweight Bash screenshot script for X11 window managers (tested on `i3`).

Pressing your screenshot key lets you select a screen region—or fall back to a full-screen capture—saves the image automatically with sequential numbering, sends a desktop notification, and pops up an optional dialog to rename the file or open it in GIMP.


## Features

- **Region or full-screen capture:** Drag to select an area with `slop`/`maim`, or press `Esc` during selection to fall back to a full-screen shot.
- **Sequential auto-naming:** Saves files as `prtsc-01.png`, `prtsc-02.png`, etc., without overwriting existing screenshots.
- **Desktop notifications:** Alerts you when a screenshot is saved (or if capture fails).
- **Optional quick actions (`zenity`):** A 30-second popup lets you give the file a custom name (replacing the `prtsc-XX` prefix and sanitizing special characters) and/or open it directly in GIMP.
- **Window-manager agnostic on X11:** Works with `i3`, `bspwm`, `dwm`, `Openbox`, `AwesomeWM`, or any X11 setup where you can bind a key.


## Dependencies

### Required
- `bash`
- `maim`
- `slop` (required by `maim -s` for area selection)
- `libnotify` (`notify-send`) + a notification daemon (such as `dunst`)

### Optional
- `zenity` (for the post-capture rename and action popup)
- `gimp` (for the "Edit in GIMP" action)


## Setup

1. **Clone or download the script** and place `screenshot.sh` somewhere in your `PATH` (for example, `~/.local/bin/screenshot.sh`):

   ```bash
   chmod +x ~/.local/bin/screenshot.sh
   ```

2. **Edit the placeholders at the top of `screenshot.sh`** to match your system:
   - Set `DIR="$HOME/YOUR_SCREENSHOTS_DIR_HERE"` to your preferred screenshot folder.
   - Set `GTK_THEME="YOUR_GTK_THEME_HERE"` to your preferred GTK theme (or remove `GTK_THEME="..."` to use your system default).

3. **Bind a key in your window manager.** For `i3` (`~/.config/i3/config`):

   ```text
   bindsym Print exec --no-startup-id ~/.local/bin/screenshot.sht exec --no-startup-id ~/.local/bin/screenshot.sh
   ```
 Reload your i3 configuration ($mod+Shift+r).


## Quirks & Notes

- **Cancelling selection takes a full-screen shot:** Pressing `Esc` while `slop` is active causes `maim -s` to exit non-zero, triggering the full-screen fallback (`maim -u`). If you prefer `Esc` to cancel completely, remove the `if ! maim -s -u ...` fallback block.
- **Auto-close timeout:** The `zenity` dialog closes automatically after 30 seconds (`--timeout=30`), keeping the default `prtsc-XX.png` filename.


## License
MIT License - feel free to use, modify, and adapt it for your own workflow. 


## Acknowledgements
Developed with the assistance of Gemini as a personal AI collaborator.
