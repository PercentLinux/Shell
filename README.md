# Percent Shell

The desktop shell of Percent Linux, built from scratch with [Quickshell](https://quickshell.org) (QML/Qt6) on Hyprland.

See [SPEC.md](SPEC.md) for the design rules, folder layout and build order.

## Status

Step 1 of 9 done: skeleton, `Theme`, `Tokens`, `Anims`, `Config` and a placeholder bar. CI loads the shell on a headless sway without errors.

## Try it

```bash
# Dependencies on Debian 13: quickshell, Hyprland, fonts "Inter" and "Material Symbols Rounded"
ln -s "$PWD" ~/.config/quickshell/percent
qs -c percent
```

Quickshell reloads on save. Module toggles and the animation scale live in `config.json`.

## Dynamic colors (matugen)

```bash
mkdir -p ~/.config/percent
matugen image ~/Pictures/wall.png -c matugen/config.toml
```

Then set `"themeSource": "matugen"` in `config.json`. `core/Theme.qml` watches `~/.config/percent/colors.json` and updates live. With `"themeSource": "preset"` the built-in Percent palette is used.
