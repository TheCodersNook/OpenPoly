# OpenPoly: Free AI Lowpoly Video Making Skill for OpenCode

**Type a topic, get a finished low-poly 3D animated video.**

Blocky characters with big expressive faces, flat-shaded sets, real camera cuts and slapstick physics: flings, flips, splats, dust clouds, stars and speed lines. Every video is silent on purpose. No captions, no voice-over, no text on screen, so the gag has to land with pictures alone.

It is free, runs on your own computer, and needs no GPU, no API keys, no stock footage and no internet while it renders.

## Watch the examples

- [**Example Reel** - 9:16 vertical, 1080x1920](Example%20Videos/Example%20Reel.MP4)
- [**Example Video** - 16:9 landscape, 1920x1080](Example%20Videos/Example%20Video.MP4)

Both files are in the [`Example Videos`](Example%20Videos) folder. Click a title to open and play it.

## What you type

```text
/reel    Example: /reel <a man buys a treadmill, tries to run on it, and gets flung off?   -> 9:16 reel
/video   Example: /video <two cats run a restaurant kitchen and everything goes wrong?>    -> 16:9 video
/fix     Example: /fix <make the crash bigger and add a slow-mo>
/status  Example: /status <list my stories and what state they are in>
```

Any model that can run shell commands and write JSON can drive it. Stronger models write funnier, better-staged stories.

## How to Use with OpenCode

1. Go to releases and download the latest version.
2. Open a chat in **OpenCode** and drop that ZIP into it.
3. Use one of the commands(/reel, /video, /fix, or /status) and type the prompt in <>.

The agent takes it from there: it unpacks the folder, installs the Python dependencies, checks that FFmpeg and uv are present, and renders the built-in example so you can watch the whole pipeline work before writing your own story.

### How to use by hand

```bash
# macOS
brew install ffmpeg uv
# Ubuntu / Debian / WSL
sudo apt install -y ffmpeg && curl -LsSf https://astral.sh/uv/install.sh | sh
```

Then, inside the skill folder:

```bash
cd "OpenPoly Low Poly Video Making Skill for Open Code"
./setup.sh          # checks the tools and installs numpy / opencv / pillow
./cb demo --draft   # renders the built-in example into stories/demo/out/
```

Run `opencode` in that folder, pick a model with `/models`, and type `/reel <anything>` or `/video <anything>`.

## Requirements

- Python 3.10+
- FFmpeg (for the MP4 encode)
- uv (keeps the Python dependencies tidy)
- Any modern CPU. No GPU required.
- macOS, Linux, or Windows through WSL.

## What you get

- Output: `stories/<name>/out/<name>.mp4`, H.264 High, 30 fps, bt709, CRF 15, 2x supersampled edges, no audio track.
- Drafts (`--draft`): half resolution and roughly 15x faster, for checking the story before the final render.
- Speed: about 0.25 s per frame per CPU core at 1080p. A 20 second reel is about 2 minutes on 4 cores, 8 minutes on 1 core.
- Rendering uses at most 75% of your CPUs and 40% of your RAM, in the background at low priority, so your machine stays usable.
- Higher quality: set `"res": 1440` or `"res": 2160` in `story.json` (4K is slow).

## Commands

```bash
./cb new <name> [--reel|--video]       scaffold a working story
./cb check <story.json>                errors plus framing and pacing warnings
./cb stills <story.json> [--at 1,2.5]  contact sheet of frames
./cb render <story.json> [--draft] [--reel|--video] [--res 1440]
./cb start render <story.json> ...     start a background job
./cb wait                              wait for it and show progress
./cb qa <video.mp4> --sheet x.jpg      verify a finished render
./cb catalog                           every set, prop, hair, hat, expression, pose and action
./cb demo [--reel|--video] [--draft]   render the built-in example
```

Agents should always use `./cb start` and then `./cb wait`, never a foreground render, so a long job cannot hit the tool timeout.

## Using it with Claude or any other agent

Claude Code and other coding agents can run it too. Point the agent at the project:

> Read AGENTS.md and .opencode/skills/chilledbeer-3d/SKILL.md in this folder, then make a 9:16 reel (or 16:9 video) about: <your topic>. Follow the workflow in AGENTS.md exactly: storyboard, story.json, `./cb check`, `./cb stills`, a draft render, fix, then the final render. No captions, no voice, no text in the video.

See [`PROMPT.md`](OpenPoly%20Low%20Poly%20Video%20Making%20Skill%20for%20Open%20Code/PROMPT.md) for the copy-paste version.

## Customising

Everything is data:

- Props live in `scripts/cb3d/props.py`. A prop is about six lines emitting boxes and spheres.
- Sets live in `sets.py`, poses in `poses.py`, hair and hats in `char.py`.

After adding something, regenerate the catalogue so the agent knows it exists:

```bash
./cb catalog > .opencode/skills/chilledbeer-3d/reference/CATALOG.md
```

## What is in this repo

```text
Example Videos/                                  the two example MP4s
OpenPoly Low Poly Video Making Skill for Open Code/
  AGENTS.md                                      instructions the agent follows
  PROMPT.md                                      the same task written for other agents
  README.md                                      the skill's own documentation
  setup.sh                                       one-time tool check and dependency install
  cb                                             the command-line entry point
  opencode.json                                  permissions so OpenCode can run ./cb safely
  .opencode/skills/chilledbeer-3d/               the skill: rules, schema, examples, engine
```

## Good to know

- Nothing is downloaded at render time: no models, textures, fonts, music or voices. Every frame is geometry the engine draws from your story.json. See [`NOTICE.md`](OpenPoly%20Low%20Poly%20Video%20Making%20Skill%20for%20Open%20Code/NOTICE.md).
- If a render fails, read the last lines that `./cb wait` prints, fix story.json and run it again. Do not retry blindly.
