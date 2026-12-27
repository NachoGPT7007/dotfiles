# Kitty · on-demand panes

Keep the working shell in focus while a clock, spectrum or system view opens beside it. The profile inherits [the dark palette](../mac-tahoe/kitty/kitty.conf), 82% opacity and a blur request of 24. Actual blur depends on the compositor.

Run from the repository root in a separate Kitty instance. Closing that instance returns you to your normal setup. The launcher resolves paths relative to this checkout. It does not modify your existing configuration.

```sh
sh kitty-rice/run.sh
```

Use Kitty 0.48.2 or a compatible version with session support, Zsh at `/usr/bin/zsh` and a Nerd Font. Install the tools you want on your PATH. For the full grid, use Fastfetch, FIGlet with the banner, small and smslant fonts, CMatrix, CAVA with PulseAudio input and ncurses output, and pactl. PipeWire with PulseAudio compatibility works too. Without FIGlet the clock falls back to digits. No binaries or artwork are bundled.

| Shortcut | Action |
|---|---|
| Ctrl + Alt + I | Color Fastfetch. Inside this pane, C, R and M switch views. |
| Ctrl + Alt + C / R / M | Add a clock, character rain or a live spectrum of the default audio output. |
| Ctrl + Alt + B / Y | Add btop or Yazi if installed. |
| Ctrl + Shift + Enter | Add a shell in the current directory. |
| Ctrl + Shift + L | Cycle Tall, Grid, Splits and Stack. |
| Ctrl + Alt + Z | Zoom the active pane or restore the layout. Hidden panes keep running. |
| Ctrl + Alt + D | Open a separate grid tab with system info, spectrum, clock and rain. Inside the grid, repeat the shortcut or press q to close the four tagged panes. |

Each individual shortcut adds another pane. Click a pane and press `q` to stop it and reclaim the space. Restore the layout before adding panes if zoomed. For a personal image, put a local PNG at `kitty-rice/portrait.png` (ignored by Git). Small panes simplify the display.

Only the tagged showcase panes bind `q` to close the group. The normal shell keeps its keyboard input. If KDE intercepts a key, change that binding in [kitty.conf](kitty.conf). The grid does not require opening a remote-control socket.
