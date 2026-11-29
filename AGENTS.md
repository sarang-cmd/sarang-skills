# AGENTS.md

Instructions for AI agents that read, use, create, or edit skills in this repository.

Sarang-Skills is a collection of skills. It is a work in progress. It is also a Claude plugin marketplace.

## Repository layout

```
.claude-plugin/
  marketplace.json    marketplace manifest
  plugin.json         plugin manifest
assets/
  icon.svg, icon.png  repository icon
skills/
  <skill-name>/
    SKILL.md          entry point, required
    references/       extra files, optional
scripts/
  count-skills.sh     counts skills, updates README.md and SKILLS.md
.github/workflows/
  count-skills.yml    runs the counter on push
AGENTS.md             this file
SKILLS.md             generated skill index, do not edit by hand
README.md             public description and skill counter
```

## If you are reading or using a skill

1. Read the `description` in the frontmatter of each `SKILL.md`. It states when the skill applies.
2. Open the full `SKILL.md` only when the task matches the description.
3. Open files in `references/` only when `SKILL.md` points to them. Read the one you need, not all of them.
4. Follow the skill as written.
5. Do not edit a skill while using it. If you find a mistake, tell the user.

## If you are creating a skill

1. Create the folder `skills/<skill-name>/`. Use lowercase letters, numbers, and hyphens only.
2. Create `skills/<skill-name>/SKILL.md` with this frontmatter:

```
---
name: <skill-name>
description: <what the skill does and when to use it>
---
```

3. Make `name` match the folder name exactly.
4. Write the `description` so an agent knows when to trigger the skill. State what the skill does, list the situations that call for it, and state when not to use it. Keep it under 1024 characters.
5. Write the body in short, direct instructions. Use examples. Keep `SKILL.md` under 500 lines.
6. Move long material to `references/`. Link each reference file from `SKILL.md` and say when to read it. Keep references one level deep. Do not link from one reference file to another.
7. Put scripts a skill needs in `skills/<skill-name>/scripts/`. Do not put them in the root `scripts/` folder.
8. Do not add secrets, API keys, tokens, or personal data.
9. Run `./scripts/count-skills.sh`.
10. Commit the skill, `README.md`, and `SKILLS.md` together.

## If you are editing a skill

- Change only what the user asked for.
- Keep `name` the same as the folder name.
- Do not rename or delete a skill unless the user asks.
- Re-run `./scripts/count-skills.sh` if you added, renamed, or removed a skill, or changed a description.

## Marketplace files

- `.claude-plugin/marketplace.json` and `.claude-plugin/plugin.json` must stay valid JSON.
- Keep `skills/` at the repository root. The plugin finds skills there.
- Keep the plugin name `sarang-skills` in both files unless the user asks to change it.
- Raise the `version` in both files when the user asks for a release.

## Counter and README

- `README.md` has a counter between the markers `SKILL_COUNT_START` and `SKILL_COUNT_END`. Do not remove the markers.
- Do not edit the counter by hand. The script sets it.
- Keep the status line in the README that says this is a work in progress, unless the user asks you to remove it.

## Commits

- Author name: `sarang-cmd`
- Author email: `sar.brawlstars@gmail.com`
- Write short commit messages in the imperative, for example `Add premium-app-design skill`.
- Do not force push unless the user asks.

## Before you finish

- Each skill folder has a `SKILL.md` with `name` and `description`.
- `name` matches the folder.
- Both JSON files in `.claude-plugin/` parse.
- `./scripts/count-skills.sh` has run and `SKILLS.md` is current.
- No secrets in any file.
