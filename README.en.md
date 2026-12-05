# cava-sakura

**[Українська](README.md)**

A living cherry-blossom landscape in your terminal that listens to your music, like [cava](https://github.com/karlstav/cava).
While it's quiet you get a clear pastel night. Start some music and the sky slowly turns stormy: lightning strikes on every strong beat,
rain falls, and ripples spread across the lake. When the music stops, the sky clears just as smoothly.

| Silence | Music |
|---|---|
| ![Clear](docs/clear.webp) | ![Storm](docs/storm.webp) |

Everything is drawn with small truecolor characters, ASCII-art style. The scene adapts to the window size, so it looks best full screen.

## What's in the picture

- a misty lake with light on the water, reflecting the mountain and the torii;
- a snow-capped mountain, distant hills and a dark forest on the shore;
- a big red torii standing in the water;
- two cherry trees forming an arch; the canopy sways in the wind and petals drift down;
- 桜 in the corner.

## How the music drives the weather

| Sound | What happens |
|---|---|
| Music starts (≈0.4 s of sound) | clouds roll in over ~4 s, it gets darker, rain starts, the wind picks up |
| Silence (≈2 s) | the storm passes over ~6 s and the clear night returns |
| Any hit | lightning at its frequency band's spot; the sky and clouds flash, the bolt is reflected in the lake |
| Loudness of the hit (bar height, like cava) | bolt size: quiet means a small, thin, distant bolt hitting the hills; loud means a close, thick, bright bolt from the very top down into the water in front of you |
| Loudness | rain density, wind strength (branches, petals), cloud speed |
| Sustained bass | choppier water, clouds glow |

**Where lightning strikes works like cava's bars.**
The sound is split into 12 bands from 50 Hz to 10 kHz (log-spaced, like cava), and each band has a fixed spot in the sky.
Kick and bass hit on the left, snare and vocals in the middle, hi-hats and cymbals on the right.
The same sound lands in the same band every time, so its lightning strikes the same place; only the zigzag changes.
The bar height (how loud the band is) sets how close the bolt is: the louder, the bigger.

Ripples on the water don't depend on the music; they're just raindrops and splashes, more of them in a storm.

Hits are detected per band from spectral flux with an adaptive threshold, and gain adjusts itself like cava's, so quiet and loud music both work.
Audio comes from the monitor of your system output (whatever is playing), no microphone needed.

## Install

Requirements: Python 3, `numpy`, PipeWire or PulseAudio (`parec` from `pipewire-pulse`/`libpulse`, or `pw-record`),
and a truecolor terminal (kitty, foot, alacritty, wezterm, konsole…).

```bash
git clone https://github.com/fort1sss/cava-sakura && cd cava-sakura
./install.sh
```

`install.sh` puts `sakura` into `~/.local/bin` and checks dependencies. If kitty is installed, it enables socket-only remote control
(`allow_remote_control socket-only`, `listen_on`), so sakura can shrink the font while it runs.
That gives the fine, video-like picture (~600×120 characters on Full HD), and the font is restored on exit.
In other terminals, make the font smaller yourself (e.g. Ctrl+−).

## Usage

```bash
sakura              # listens to system audio
sakura --demo       # fake beat: 30 s storm, 12 s silence, to see it without music
sakura --storm      # storm right away
sakura --no-audio   # clear weather only (toggle the storm with s)
```

| Key | Action |
|---|---|
| `q` / `Esc` | quit |
| space | pause |
| `s` | manual storm: auto → storm → clear → auto |
| `b` | characters ↔ colour blocks |
| `+` / `-` | more / less wind |
| `r` | new trees |

Options:
- `--font N`: kitty font size while running (default 4; `0` keeps the current size).
- `--source NAME`: a different audio source (see `pactl list short sources`).
- `--fps N` (default 30), `--blocks`, `--seed N`.

## Performance

With a tiny font that's ~75k cells per frame. A frame takes ~25 ms in clear weather and ~40 ms in a storm
(only changed rows are sent to the terminal), which gives ~25–30 fps. For a lighter load use `sakura --font 6` or `--fps 15`.

## Inspiration

The TikTok video "Красивая сакура на Python" (@i_tramp) and [cava](https://github.com/karlstav/cava). The code is written from scratch.

## License

MIT
