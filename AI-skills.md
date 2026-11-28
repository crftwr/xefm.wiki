A skill teaches the AI agent in an XeFM session how to do one job: which
files to look at, which script to run, where the results go. Put it in
`~/.xefm/skills/<name>/` and every agent session XeFM starts gets it. Agents
you run anywhere else don't. Each skill is also an action of the file list,
`skill:<name>`, so you can run it on the selection without typing a request:
from **Ask AI Agent About Selection…**, from the command palette, or from a
key you bind in `KEY_BINDINGS`. See
[Your own skills](https://crftwr.github.io/xefm/doc/AI_AGENT_SESSIONS_FEATURE.html#your-own-skills-xefmskills)
in the manual.

> Skills in `~/.xefm/skills/` need XeFM 1.18.0. Any of the
> [[AI agents|AI-agents]] with a preset gets them.

A skill is a plain [Agent Skills](https://agentskills.io) folder: a
`SKILL.md` plus any scripts it uses. Some jobs that would otherwise need an
extension package are a few paragraphs of instructions and a short script as
a skill, and you can change one by asking the agent to.

A skill runs through the agent with your permissions. XeFM confirms each
copy, move and trash the agent asks for, but the skill's scripts run as
you. Read a skill before you install it.

## Skills

Kept by the XeFM project in
[crftwr/xefm-extensions](https://github.com/crftwr/xefm-extensions/tree/main/skills),
beside the official extension packages.

| Skill | What it does | Needs | Source |
|---|---|---|---|
| image-resize | Resizes or converts the selected images in bulk: to a preset (854x480, 1366x768, 1920x1080, 320x568), a custom size, a percentage or a longest side. It can fit inside, fill and crop, or stretch, and never enlarges unless asked. It applies the EXIF orientation, converts to JPEG, PNG or WebP with a quality setting, and can strip metadata such as location. It asks whether to save the results beside the originals under new names or in the other pane's folder; on request, into a subfolder or in place of the originals (which go to the trash first). Local images only. | [uv](https://docs.astral.sh/uv/) (it fetches Pillow) | [crftwr/xefm-extensions](https://github.com/crftwr/xefm-extensions/tree/main/skills/image-resize) |

## Community skills

None yet. See [Adding yours to this page](#adding-yours-to-this-page).

## Installing one

The easiest way is to ask in an XeFM agent session, giving the skill's
folder:

> Install the skill at
> https://github.com/crftwr/xefm-extensions/tree/main/skills/image-resize
> as an XeFM skill.

Or by hand. On macOS and Linux:

```sh
d=~/.xefm/skills/image-resize
u=https://raw.githubusercontent.com/crftwr/xefm-extensions/main/skills/image-resize
mkdir -p "$d/scripts"
curl -fsSL -o "$d/SKILL.md" "$u/SKILL.md"
curl -fsSL -o "$d/scripts/image_resize.py" "$u/scripts/image_resize.py"
```

On Windows, in PowerShell:

```powershell
$d = "$HOME\.xefm\skills\image-resize"
$u = "https://raw.githubusercontent.com/crftwr/xefm-extensions/main/skills/image-resize"
New-Item -ItemType Directory -Force "$d\scripts" | Out-Null
Invoke-WebRequest "$u/SKILL.md" -OutFile "$d\SKILL.md"
Invoke-WebRequest "$u/scripts/image_resize.py" -OutFile "$d\scripts\image_resize.py"
```

The next agent session has it. A session that was already open doesn't, so
start a new one. `xefmctl skill check image-resize` in a session (or
`xefm skills check image-resize` where `xefm` is on PATH) says whether it is
in order.

## Writing your own

Ask for it in a session, as in the manual:

> Write a skill that sorts photos into year/month folders by date taken, and
> install it as an XeFM skill.

The agent writes the folder and checks it. To change a skill, tell the agent
what to change. A skill that works in XeFM reads the panes and the selection
with `xefmctl` and changes files only through `xefmctl copy|move|trash`, so
you confirm each change in XeFM. The skills on this page are examples of
that.

## Adding yours to this page

Put the skill's folder in a repository of yours and add a row under
[Community skills](#community-skills), in the same columns as the table above, with a link to the folder in **Source**. Say what it needs (a program, a
Python package fetched by `uv`), and which platforms you have tried it on.
