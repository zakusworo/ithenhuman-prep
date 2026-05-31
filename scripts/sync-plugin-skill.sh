#!/usr/bin/env bash
# Regenerate the bundled plugin copy of SKILL.md and lock the plugin manifest
# version to the SKILL.md frontmatter version. Run after editing SKILL.md.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill="$repo_root/SKILL.md"
bundled="$repo_root/plugins/ithenhuman-prep/skills/ithenhuman-prep/SKILL.md"
plugin="$repo_root/plugins/ithenhuman-prep/.claude-plugin/plugin.json"

mkdir -p "$(dirname "$bundled")"
cp "$skill" "$bundled"
echo "synced bundled SKILL.md -> $bundled"

skill_version="$(sed -n '/^---[[:space:]]*$/,/^---[[:space:]]*$/ s/^version:[[:space:]]*//p' "$skill" | head -n1 | tr -d '\r')"
[ -n "$skill_version" ] || { echo "could not parse 'version:' from SKILL.md" >&2; exit 1; }

# Replace the version field in plugin.json with the SKILL.md version.
tmp="$plugin.tmp"
sed "s/\(\"version\"[[:space:]]*:[[:space:]]*\"\)[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\(\"\)/\1$skill_version\2/" "$plugin" > "$tmp"
mv "$tmp" "$plugin"
echo "set plugin.json version -> $skill_version"
