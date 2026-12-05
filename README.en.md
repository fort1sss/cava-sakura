# cava-sakura

**[Українська](README.md)**

A living cherry-blossom landscape in your terminal that listens to your music, like [cava](https://github.com/karlstav/cava).
While it's quiet you get a clear pastel night. Start some music and a soft rain slowly sets in, a row of water spouts leaps out of the lake
(exactly like cava's bars), and lightning strikes on every beat. When the music stops, the sky clears just as smoothly.

| Silence | Music |
|---|---|
| ![Clear](docs/clear.webp) | ![Rain](docs/rain.webp) |

Everything is drawn with small truecolor characters, ASCII-art style. The scene adapts to the window size, so it looks best full screen.

## What's in the picture

- a misty lake with light on the water, reflecting the mountain and the torii;
- a snow-capped mountain, distant hills and a dark forest on the shore;
- a big red torii standing in the water;
- two cherry trees forming an arch; the canopy sways in the wind and petals drift down;
- 桜 in the corner.

## How the music drives the picture

| Sound | What happens |
|---|---|
| Music starts (≈0.4 s of sound) | over ~4 s the sky turns soft grey, light clouds appear, a gentle rain starts, the wind picks up |
| Silence (≈2 s) | the rain passes over ~6 s and the clear night returns |
| The whole spectrum | **water spouts** in a row across the lake, exactly like cava's bars: 24 bands from 40 Hz to 12 kHz, bass on the left, highs on the right, height = band level, instant rise and gravity fall |
| Beat (kick, bass ≈50–300 Hz) | **lightning** (each kick strikes its own fixed spot; louder means closer and bigger) and **all spouts jump at once** |
| Loudness | rain density, wind strength (branches, petals) |

The spouts have volume: a shaded side and a lit side, water running upward, a foam cap with spray,
a splash at the surface and a reflection in the lake. Gain adjusts itself (like cava's autosens) and the highs are lifted a little (like cava's eq),
so quiet and loud music both work. Lightning flashes are soft, with no flicker.

Ripples on the water don't depend on the music; they're just raindrops and splashes, more of them in the rain.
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
sakura --demo       # fake beat: 30 s of rain with spouts and lightning, 12 s silence, to see it without music
sakura --storm      # rain right away
sakura --no-audio   # clear weather only (toggle the rain with s)
```

| Key | Action |
|---|---|
| `q` / `Esc` | quit |
| space | pause |
| `s` | manual rain: auto → rain → clear → auto |
| `b` | characters ↔ colour blocks |
| `+` / `-` | more / less wind |
| `r` | new trees |

Options:
- `--font N`: kitty font size while running (default 4; `0` keeps the current size).
- `--source NAME`: a different audio source (see `pactl list short sources`).
- `--fps N` (default 30), `--blocks`, `--seed N`.

## Performance

With a tiny font that's ~75k cells per frame. A frame takes ~25 ms in clear weather and ~35 ms in the rain
(only changed rows are sent to the terminal), which gives ~25–30 fps. For a lighter load use `sakura --font 6` or `--fps 15`.

## Inspiration

The TikTok video "Красивая сакура на Python" (@i_tramp) and [cava](https://github.com/karlstav/cava). The code is written from scratch.

## License

MIT
