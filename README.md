# CustomShell

A standalone STAXR desktop profile for Arch Linux. This release targets the Hyprland 0.50 hyprlang configuration format and swww. Use a Ghostty build that exposes the cursor uniforms used by the bundled GLSL shader.

## Try the profile

Start with a fresh test user in an Arch VM with graphics acceleration. Install Hyprland, hypridle, hyprlock, Wayland-enabled Rofi, Ghostty, swww, PipeWire (including pw-play), WirePlumber, Python 3, btop, fastfetch, cava and yazi. For Yazi previews, install chafa and the preview helpers for your file formats. CAVA uses its detected audio backend; choose the playback monitor in its input configuration if your system defaults to a microphone.

From the repository root, run the following in the test user's shell. Copying the profile can replace existing configuration files.

```sh
mkdir -p ~/.config
cp -R config/. ~/.config/
```

Log into a Hyprland session. The Super key is usually the Windows key.

| Shortcut | Action |
| --- | --- |
| Super + Space | Application launcher |
| Super + Enter | Ghostty terminal |
| Super + E | Yazi file browser |
| Super + B / V / I | btop / CAVA / fastfetch |
| Super + L | Lock session |
| Super + 1–9 | Change workspace and crossfade between two bundled wallpapers |
| Super + Shift + 1–9 | Move window to workspace |
| Super + Q | Close active window |

The idle timer requests a lock after five minutes. Hyprlock displays the clock and current memory usage. Unlock with your account's configured PAM method. Window events play short local tones. Remove the screen_shader setting to turn off the CRT treatment.

## STAXR flight deck

Install Quickshell with QtQuick Layouts, WirePlumber (wpctl), and brightnessctl alongside the desktop dependencies. The Hyprland profile starts the flight deck at login. After copying the profile into an existing session, run `qs -c staxr` to open it immediately.

Click a workspace number to switch. CPU and RAM gauges show sampled utilization. Drag around the VOL or LUX arc and release to apply a percentage. A dash indicates an unavailable device or control. Brightness uses the device selected by brightnessctl and requires the usual user access to that backlight.

### Corner HUD

The expandable **DECK [+]** tab in the lower-right corner opens six shortcuts for applications, a terminal, files, telemetry, the audio spectrum and session locking. Selecting an action folds the deck away. On wider panels, segmented CPU and RAM bars sit beside the workspace controls. Compact panels retain the circular telemetry layout.

The game-style telemetry and corner shortcuts draw inspiration from [CyberArch-Shell](https://github.com/ARCANGEL0/CyberArch-Shell).
