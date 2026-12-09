# mpv Unified Remote

Custom remote for [Unified Remote](https://www.unifiedremote.com/) to control the [mpv](https://mpv.io/) media player.

## Features

- **Chapter navigation** — previous / next chapter
- **Seek** — arrow buttons seek backward/forward 5 s, and 1 minute
- **Volume** — up / down / mute
- **Playback** — play/pause, stop, fullscreen
- **Title bar** — shows the current mpv window title (auto-updates)

## Buttons

| Button        | Action                | mpv key | mpv default binding        |
|---------------|-----------------------|---------|----------------------------|
| previous      | `chapter_previous`    | `PgDn`  | `add chapter -1`           |
| next          | `chapter_next`        | `PgUp`  | `add chapter 1`            |
| left          | `seek_backward`       | `Left`  | `seek -5`                  |
| right         | `seek_forward`        | `Right` | `seek 5`                   |
| arrowdown     | `seek_backward_min`   | `Down`  | `seek -60`                 |
| arrowup       | `seek_forward_min`    | `Up`    | `seek 60`                  |
| vup           | `volume_up`           | `0`     | `add volume 2`             |
| vdown         | `volume_down`         | `9`     | `add volume -2`            |
| vmute         | `volume_mute`         | `m`     | `cycle mute`               |
| playpause     | `play_pause`          | `Space` | `cycle pause`              |
| stop          | `stop`                | `q`     | `quit`                     |
| fullscreen    | `fullscreen`          | `f`     | `cycle fullscreen`         |

All bindings are mpv defaults, so the remote works out of the box. If you have
customized `input.conf`, adjust the keys in `remote.lua` accordingly.

## Installation

1. Copy the `mpv` folder into your Unified Remote custom remotes directory:
   ```
   C:\ProgramData\Unified Remote\Remotes\Custom\mpv
   ```
2. Restart the Unified Remote server (or refresh remotes).
3. The **mpv** remote should now appear in the Unified Remote app.

## Detection & launch

- `events.detect` looks for mpv in:
  - `C:\Program Files\mpv`
  - `C:\Program Files (x86)\mpv`
  - `C:\mpv`
- `actions.launch` starts `mpv.exe`. If mpv is installed elsewhere, edit the
  path in `remote.lua` (or add it to your `PATH`).

## Files

- `meta.prop` — remote metadata
- `layout.xml` — remote layout (buttons)
- `remote.lua` — actions / key sending
- `icon.png`, `icon_hires.png` — remote icons

## License

AGPL-3.0
