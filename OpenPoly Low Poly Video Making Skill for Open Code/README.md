# chilledbeer-studio: silent 3D animated videos from a prompt

Type a topic, get a finished **low-poly 3D animated video**: chunky blocky characters with big expressive faces, flat-shaded
sets, real camera cuts, slapstick physics (flings, flips, splats), dust, stars and speed lines. **No captions, no voice, no
text: pure picture**, so the gag has to land visually.

```
/reel  a man buys a treadmill, sets it to top speed and ties himself to it     -> 1080x1920, 9:16
/video two cats run a restaurant kitchen and everything goes wrong              -> 1920x1080, 16:9
/fix   make the crash bigger and add a slow-mo
```

## Install (once)

```bash
# macOS:  brew install ffmpeg uv      Linux/WSL:  sudo apt install ffmpeg && curl -LsSf https://astral.sh/uv/install.sh | sh
curl -fsSL https://opencode.ai/install | bash        # OpenCode, then open a new terminal
./setup.sh                                           # checks tools, installs numpy/opencv/pillow
./cb demo --draft                                    # renders the built-in example (stories/demo/out/)
```

Then in this folder run `opencode`, pick a model with `/models`, and type `/reel <anything>` or `/video <anything>`.
Any model that can run shell commands and write JSON works (stronger models write funnier, better-staged stories).
Needs: Python 3.10+, ffmpeg, no GPU, no internet at render time, no downloads.

## What you get

- Output: `stories/<name>/out/<name>.mp4`: H.264 High, 30 fps, bt709, CRF 15, 2x supersampled edges, **no audio track**.
- Drafts (`--draft`): half resolution, ~15x faster, for checking the story.
- Speed: roughly 0.25 s per frame per CPU core at 1080p (a 20 s reel: ~2 min on 4 cores, ~8 min on 1 core). Rendering uses
  at most 75% of your CPUs and 40% of your RAM, in the background with low priority.
- Higher quality: `"res": 1440` or `2160` in story.json (4K is slow).

## How it works

The agent (OpenCode + the `chilledbeer-3d` skill) writes `stories/<name>/story.json`: a cast of characters, props, and a list
of shots, each with a camera and timed actions (walk, run, jump, fling, fall, expressions, gestures, emotes, particle
bursts, screen effects, transitions). The engine in `.opencode/skills/chilledbeer-3d/scripts/cb3d/` is a small software
3D renderer (numpy + OpenCV): flat-shaded convex primitives, depth-sorted, near-plane clipped, supersampled, with fog,
sky, soft shadows, hair and capes that trail behind motion, and a camera director (push, orbit, follow, shake, dutch).

You can also hand-edit any story.json. Commands:

```
./cb new <name> [--reel|--video]       scaffold a working story
./cb check <story.json>                errors + framing/pacing warnings
./cb stills <story.json> [--at 1,2.5]  contact sheet of frames
./cb render <story.json> [--draft] [--reel|--video] [--res 1440]      (foreground; agents use `start` + `wait`)
./cb start render <story.json> ...  /  ./cb wait                      (background job)
./cb qa <video.mp4> --sheet x.jpg      verify a render
./cb catalog                           every set, prop, hair, hat, expression, pose, action
./cb demo [--reel|--video] [--draft]   render the built-in example
```

## Customising

Everything is data: add props in `scripts/cb3d/props.py` (a prop is ~6 lines emitting boxes/spheres), sets in `sets.py`,
poses in `poses.py`, hair/hats in `char.py`. Then run `./cb catalog > .opencode/skills/chilledbeer-3d/reference/CATALOG.md`
so the agent knows about them.

The earlier talking-head editing skill (`chilledbeer-edit`, `/edit`) was replaced by this one; it is still in your original zip.
