# Percent Shell

The desktop shell of Percent Linux, built from scratch with [Quickshell](https://quickshell.org) (QML/Qt6) on Hyprland.

See [SPEC.md](SPEC.md) for the design rules, folder layout and build order.

## Status

Steps 1-3 of 9 done: skeleton, `Theme`, `Tokens`, `Anims`, `Config`, the real bar and its services. CI smoke test loads the shell on a headless sway without QML errors.

## Try it

```bash
# Dependencies on Debian 13: quickshell, Hyprland, fonts "Inter" and "Material Symbols Rounded"
ln -s "$PWD" ~/.config/quickshell/percent
qs -c percent
```

Quickshell reloads on save. Module toggles, bar options and the animation scale live in `config.json`.

## Bar

One bar per screen, with a single entry file `modules/bar/Bar.qml`:

- **Left:** Hyprland workspace indicators (active pill, occupied/empty dots; click to switch, wheel to cycle) and the active window title (elided, fades out when nothing is focused).
- **Center:** clock pill using `bar.clockFormat`.
- **Right:** StatusNotifier system tray (left click activate, right click menu, middle click secondary action) and status icons for network, volume/mic and battery. Battery hides itself on devices without a battery.

Options in `config.json` under `"bar"`: `workspaceCount`, `showActiveWindow`, `showTray`, `showAudio`, `showNetwork`, `showBattery`, `clockFormat`.

Modules never read system state directly; they use `services/` (`Hypr`, `Audio`, `Network`, `Battery`, `Tray`). Outside Hyprland `Hypr` stays inactive, so the bar still runs safely on another compositor. `Network` uses NetworkManager's `nmcli` (and reports disconnected when `nmcli` is absent).

## Dynamic colors (matugen)

```bash
mkdir -p ~/.config/percent
matugen image ~/Pictures/wall.png -c matugen/config.toml
```

Then set `"themeSource": "matugen"` in `config.json`. `core/Theme.qml` watches `~/.config/percent/colors.json` and updates live. With `"themeSource": "preset"` the built-in Percent palette is used.
