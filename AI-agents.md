XeFM opens an AI coding agent beside the file manager with **Tools ▸ AI Agent
Here** (`agent`, `>` in every keymap preset), the **Screens…** switcher's
"New … in" row, and **Ask AI Agent…** (`ask_agent`, with a request you type
or one saved in `AGENT_PROMPTS`). Claude Code is supported in XeFM itself
(`'preset': 'claude-code'`); see
[AI agent sessions](https://crftwr.github.io/xefm/doc/AI_AGENT_SESSIONS_FEATURE.html).
This page is for the other agents: entries for `AGENTS` in `config.py`,
written and kept up by the people who use them.

An entry is listed (in the menu, the Screens switcher and the agent picker)
only while its program is found on `PATH`.

What every agent gets, preset or not:

- `xefmctl` in its shell, with a key that marks the session as an agent's.
  XeFM confirms every copy, move and trash it asks for, refuses `delete`,
  and asks before its first read off the local disk. That holds for any
  agent, whatever it decides to do.
- The `XEFM_*` variables every program XeFM starts gets, `XEFM_SESSION`
  among them, which is how the `xefm` skill knows it is inside XeFM.

What a preset adds and an agent without one has to get some other way: the
`xefm` skill handed to it at start, the rules appended to its system prompt,
and its own permission settings (Claude Code's deny list for `rm`, `mv`
and the like).

## The skill, once

Neither CLI below takes a skills folder on its command line, but both read
the user skills folder `~/.agents/skills/`. Install the skill there once:

```sh
xefm skill --install ~/.agents/skills
```

The skill carries the rules for working in XeFM (start with `xefmctl
state`, change files only through `xefmctl ... --wait`, never delete for
good), so the agent gets them with it. An installed skill does not follow
XeFM's updates: run the command again after you update XeFM.

## Codex CLI

```python
AGENTS = [
    {'name': 'Claude Code', 'command': ['claude'], 'preset': 'claude-code'},
    {'name': 'Codex', 'command': ['codex']},
]
```

`ask_agent` appends the request as the last argument (`prompt_args`
defaults to `['{prompt}']`), which starts Codex's interactive session with
it. Codex reads skills from `~/.agents/skills/` and the project's
`.agents/skills/` ([Codex: Agent Skills](https://developers.openai.com/codex/skills)).

Not limited in Codex itself: its own shell can still run `rm` and `mv`.
Use its approval settings for that, as you would outside XeFM.

## Gemini CLI

```python
AGENTS = [
    {'name': 'Claude Code', 'command': ['claude'], 'preset': 'claude-code'},
    {'name': 'Gemini CLI', 'command': ['gemini'], 'prompt_args': ['-i', '{prompt}']},
]
```

`-i` (`--prompt-interactive`) starts the interactive session with the
request; check `gemini --help` for your version. Gemini CLI reads skills
from `~/.gemini/skills/` and `~/.agents/skills/`
([Gemini CLI: Agent Skills](https://geminicli.com/docs/cli/skills/)).

Do not point `GEMINI_SYSTEM_MD` at `{rules_file}`: it *replaces* Gemini's
system prompt rather than adding to it.

As with Codex, Gemini's own shell is not limited by XeFM.

## Placeholders

An entry without a preset can put these in `command` and `prompt_args`;
XeFM fills them in when it starts the session:

| Placeholder | Becomes |
|---|---|
| `{skills_dir}` | a skills folder holding the `xefm` skill of the running XeFM |
| `{skill_dir}` | the `xefm` skill's own folder |
| `{plugin_dir}` | the same skill as a Claude Code plugin folder |
| `{rules}` / `{rules_file}` | XeFM's rules plus `AGENT_RULES`, as text / in a Markdown file |
| `{settings_file}` | a JSON file of the entry's `settings` |
| `{prompt}` | the request, for `ask_agent` |

When an agent gains an option that takes a skills folder or an extra system
prompt, use `{skills_dir}` and `{rules}` (or `{rules_file}`) in its
`command`, and update this page.
