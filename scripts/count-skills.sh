#!/usr/bin/env bash
# Counts skills (folders in skills/ that contain a SKILL.md) and updates README.md and SKILLS.md.
set -euo pipefail
cd "$(dirname "$0")/.."

count=0
list=""
for f in skills/*/SKILL.md; do
  [ -e "$f" ] || continue
  dir=$(dirname "$f")
  name=$(basename "$dir")
  desc=$(awk '/^description:/{sub(/^description: */,""); print; exit}' "$f" | cut -c1-160)
  count=$((count+1))
  list="${list}- [\`${name}\`](${dir}/SKILL.md): ${desc}...\n"
done

# Update the counter between markers in README.md
sed -i "s|<!-- SKILL_COUNT_START -->.*<!-- SKILL_COUNT_END -->|<!-- SKILL_COUNT_START -->${count}<!-- SKILL_COUNT_END -->|" README.md
sed -i "s|skills-[0-9]*-blue|skills-${count}-blue|" README.md

printf "# Skill index\n\nTotal skills: %s\n\n%b" "$count" "$list" > SKILLS.md
echo "Skills: $count"
