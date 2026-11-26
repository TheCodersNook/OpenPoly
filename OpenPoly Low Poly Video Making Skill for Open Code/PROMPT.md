# Using this project without OpenCode

Any coding agent that can run shell commands can use it. Give it this:

> Read AGENTS.md and .opencode/skills/chilledbeer-3d/SKILL.md in this folder, then make a **9:16 reel** (or **16:9 video**)
> about: <your topic>. Follow the workflow in AGENTS.md exactly (storyboard -> story.json -> `./cb check` -> `./cb stills`
> -> draft render -> fix -> final render). No captions, no voice, no text in the video.

Or write the `story.json` yourself: `./cb new mystory --reel`, edit `stories/mystory/story.json`
(see `.opencode/skills/chilledbeer-3d/reference/SCHEMA.md`), then `./cb render stories/mystory/story.json`.
