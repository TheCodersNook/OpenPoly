# chilledbeer-studio: instructions for the agent

This project turns a topic into a **silent low-poly 3D animated video**: blocky characters, flat-shaded sets, camera
cuts, physical comedy. No captions, no voice, no text, pure picture. You write the story; the engine renders it.

- `/reel <topic>`  -> 9:16, 1080x1920, 15-35 s
- `/video <topic>` -> 16:9, 1920x1080, 30-90 s
- `/fix <feedback>` -> change the latest story
- `/status` -> list the stories and their state

**Always load the `chilledbeer-3d` skill first** (`.opencode/skills/chilledbeer-3d/SKILL.md`). It has the rules, the
story.json schema and the directing guide. Read `reference/SCHEMA.md` and `reference/ACTIONS.md` before writing a story,
and open `examples/` for a working story to copy the shape from.

## The workflow (follow every step; do not skip the checks)

1. **Storyboard**: write one line per shot in chat (what is on screen, camera size, what changes). Hook in the first
   second, escalation, payoff, button. The story must be understandable with the sound off.
2. **Scaffold**: `./cb new <short-name> --reel` or `--video` (creates `stories/<name>/story.json` from a working example),
   then **rewrite the whole file** for the topic: new cast, props, shots. Choose characters, props and a set that match the
   topic (`./cb catalog` lists everything available). Invent when the topic is vague; do not ask questions.
3. **Check**: `./cb check stories/<name>/story.json`. Zero errors is required; understand every warning.
4. **Look**: `./cb stills stories/<name>/story.json` (writes `stories/<name>/out/stills.jpg`; view it if you can see
   images). Use `--at 2.5,6` to inspect exact moments.
5. **Draft**: `./cb start render stories/<name>/story.json --draft --reel` (or `--video`), then `./cb wait` repeatedly until
   `FINISHED exit=0`. Then `./cb qa stories/<name>/out/<name>_draft.mp4 --sheet stories/<name>/out/qa.jpg`.
6. **Revise** story.json until the gag reads clearly, framing is right and there are no warnings you cannot justify.
7. **Final**: `./cb start render stories/<name>/story.json --reel` (or `--video`; no `--draft`), `./cb wait` until
   FINISHED, then `./cb qa stories/<name>/out/<name>.mp4`. Report: file path, length, resolution, and the one-line gag.

## Hard rules

- Never put text in the video (no captions, titles, subtitles, signs with words). The engine cannot render text on purpose.
- Never render in the foreground. Always `./cb start ...` then `./cb wait`; a long job would hit the tool timeout.
- Never delete files in `stories/`. Edit story.json in place or create a new story folder.
- The engine is dependency-light (numpy, opencv, pillow, ffmpeg) and uses the CPU only. Do not install anything else.
- Do not edit the engine in `.opencode/skills/chilledbeer-3d/scripts/` while making a video. If something seems broken,
  work around it in story.json and tell the user what you saw.
- If a render fails, read the last lines of the log (`./cb wait` prints them), fix story.json and re-run. Do not retry blindly.
