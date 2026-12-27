# MacTahoe · Fedora KDE

**Plasma 6.8**　/　**Wayland**　/　**Konveyor**　/　**Kitty**

![MacTahoe desktop with a floating Dock, desktop clock and widgets](screenshots/desktop.webp)

A macOS-inspired desktop with scrolling tiling. Three fingers left or right scroll through windows. Three fingers up or down switch workspaces. The windows below were floated for the screenshots.

| Launchpad | Desk |
|:---:|:---:|
| [![Application launcher](screenshots/launcher.webp)](screenshots/launcher.webp) | [![Kitty and KCalc](screenshots/apps.png)](screenshots/apps.png) |

## Terminal

[Optional Kitty rice](kitty-rice/) adds on-demand panes and a four-pane showcase to the same frosted palette. Run `sh kitty-rice/run.sh` from this repository to try it in a separate instance.

![Kitty with a translucent background, Starship prompt and color-coded Fastfetch keys](screenshots/fastfetch.png)

The prompt uses a muted rainbow. Fastfetch groups the system, session, desktop and usage labels by color. The memory and disk bars show percentages only.

| Component | Settings |
|---|---|
| [Kitty](mac-tahoe/kitty/kitty.conf) | JetBrainsMono Nerd Font · 11.5 pt · 82% opacity |
| [Starship](mac-tahoe/starship.toml) | [Zsh snippet](mac-tahoe/zshrc.example) · segmented prompt |
| [Fastfetch](mac-tahoe/fastfetch/config.jsonc) | Fedora logo · colored keys · anonymous title |
| [Konveyor](mac-tahoe/konveyor/config.kdl) | Horizontal scroll · dynamic workspaces · half and full width presets |
| Plasma | [KWin effects](mac-tahoe/plasma/kwinrc.example) · [panel settings](mac-tahoe/plasma/plasmashellrc.example) |

### Try the terminal

From the repository root, with Kitty and Fastfetch installed, open a separate window to preview the colors. Press Enter to close it.

```sh
kitty --config "$PWD/mac-tahoe/kitty/kitty.conf" --hold \
  env -u NO_COLOR fastfetch --pipe false --config "$PWD/mac-tahoe/fastfetch/config.jsonc"
```

For the prompt, run the following inside a fresh Zsh session with Starship installed.

```sh
export STARSHIP_CONFIG="$PWD/mac-tahoe/starship.toml"
eval "$(starship init zsh)"
```

The public profile uses `guest@fedora` and a fixed prompt label. Personal shortcuts and the city name were covered during capture. The screenshots show the local interface language, app icons and time.

## Desktop

| Part | Source |
|---|---|
| Theme, window decorations and Dock | [MacTahoe Liquid KDE](https://github.com/lestercorderomurillo/macos-tahoe-liquid-kde) · Dark |
| Wallpaper | MacGoldenGate · dark variant from the theme |
| Desktop widgets | [Liquid Glass widgets](https://github.com/jaxparrow07/liquidglass-kde-widgets) · [Modern Clock](https://github.com/prayag2/kde_modernclock) |
| Panel styling | [Panel Colorizer](https://github.com/luisbocanegra/plasma-panel-colorizer) |
| Scrolling tiling | [Konveyor](https://github.com/DevL0rd/Konveyor) |

### Window controls

| Keys | Action |
|---|---|
| Meta + ← / → | Half / full column width |
| Meta + ↑ / ↓ | Half height / reset height |
| Meta + Shift + ↑ / ↓ | Switch workspace |
| Meta + H / L | Focus the adjacent column |

### Reuse

- The snapshot was taken on Fedora 45 with Plasma and KWin 6.8.4, Kitty 0.48.2, Starship 1.28.1 and Fastfetch 2.68.1.
- Compare files with your existing configuration before copying anything. The Plasma examples contain selected settings. Match TOP and DOCK to your local panel IDs and install the corresponding effects first.
- Check the scrolling configuration with `konveyor validate -c "$PWD/mac-tahoe/konveyor/config.kdl"`. It uses Konsole for Meta + Return. Change the binding if you prefer Kitty.
- The Konveyor configuration is adapted from the [upstream defaults](https://github.com/DevL0rd/Konveyor/blob/e7bae282bfd569fa4d7580a98db6add061e701b6/data/default-config.kdl) under [GPL-3.0-or-later](mac-tahoe/konveyor/LICENSE). Theme packages, font files and plugin binaries are obtained separately from their maintainers.
