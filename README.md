<p align="center"><img src="assets/icon.png" width="128" alt="Sarang-Skills icon"></p>

# Sarang-Skills

![skills](https://img.shields.io/badge/skills-1-blue)
![status](https://img.shields.io/badge/status-work%20in%20progress-orange)

This will be a collection of skills. Still working on it. Work in progress.

## Install

Add this repository as a marketplace, then install the plugin:

```
/plugin marketplace add sarang-cmd/Sarang-Skills
/plugin install sarang-skills@sarang-skills
```

## Skill counter

Total skills: **<!-- SKILL_COUNT_START -->1<!-- SKILL_COUNT_END -->**

The counter updates by itself on every push to `main`. To update it by hand, run:

```bash
./scripts/count-skills.sh
```

See [SKILLS.md](SKILLS.md) for the full list.

## Structure

```
.claude-plugin/
  marketplace.json
  plugin.json
assets/
  icon.svg
  icon.png
AGENTS.md
skills/
  <skill-name>/
    SKILL.md
    references/   (optional)
```

Each skill is a folder with a `SKILL.md` file. The file starts with `name` and `description` frontmatter.

## Skills

See [SKILLS.md](SKILLS.md).
