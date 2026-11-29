# claude

My Claude setup in one place: global instructions, custom skills, and slash commands. Works with Claude Code directly and doubles as the source of truth for skills I upload to claude.ai.

## Layout

```
CLAUDE.md          Global instructions — how I want Claude to work with me
skills/            Custom skills, one folder per skill (each has a SKILL.md)
  _template/       Copy this to start a new skill
commands/          Slash commands for Claude Code (one .md file per command)
install.sh         Links everything into ~/.claude for Claude Code
```

## Using it

**Claude Code**

```bash
git clone https://github.com/saifallahham/claude ~/claude-home
cd ~/claude-home && ./install.sh
```

`install.sh` symlinks `CLAUDE.md`, each skill and each command into `~/.claude/`, so a `git pull` updates them everywhere. It never overwrites a real file; it skips anything already there that isn't a link into this repo.

**claude.ai**

Zip a skill folder (for example `skills/my-skill/`) and upload it under Settings → Capabilities → Skills, or ask Claude in chat to add it.

## Adding a skill

1. `cp -r skills/_template skills/<skill-name>`
2. Edit `skills/<skill-name>/SKILL.md`: set `name` to the folder name, write a one-line `description` saying when to use it, then the steps.
3. Commit. Run `./install.sh` again on any machine to pick it up.

## Keep out of this repo

This repo is public. Don't commit phone numbers, addresses, API keys, `.env` files or `settings.local.json`. `.gitignore` covers the common ones.
