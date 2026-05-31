#!/usr/bin/env bash
# Guard against version drift across SKILL.md frontmatter, CHANGELOG.md, and the
# plugin manifest. Run in CI so bumping one place and forgetting the others is a
# red check.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill="$repo_root/SKILL.md"
changelog="$repo_root/CHANGELOG.md"
plugin="$repo_root/plugins/ithenhuman-prep/.claude-plugin/plugin.json"

# Version from the first YAML frontmatter block of SKILL.md (strip CR for safety).
skill_version="$(sed -n '/^---[[:space:]]*$/,/^---[[:space:]]*$/ s/^version:[[:space:]]*//p' "$skill" | head -n1 | tr -d '\r')"
[ -n "$skill_version" ] || { echo "could not parse 'version:' from SKILL.md frontmatter" >&2; exit 1; }

# Latest version heading in CHANGELOG: "## [X.Y.Z]" with or without a trailing date.
changelog_version="$(sed -n 's/^## \[\([0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\)\].*/\1/p' "$changelog" | head -n1 | tr -d '\r')"
[ -n "$changelog_version" ] || { echo "could not find a '## [X.Y.Z]' heading in CHANGELOG.md" >&2; exit 1; }

# Version from the plugin manifest.
plugin_version="$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\)".*/\1/p' "$plugin" | head -n1 | tr -d '\r')"
[ -n "$plugin_version" ] || { echo "could not parse 'version' from plugin.json" >&2; exit 1; }

fail=0
if [ "$skill_version" != "$changelog_version" ]; then
  echo "version drift: SKILL.md=$skill_version but latest CHANGELOG=$changelog_version" >&2
  fail=1
fi
if [ "$skill_version" != "$plugin_version" ]; then
  echo "version drift: SKILL.md=$skill_version but plugin.json=$plugin_version" >&2
  fail=1
fi
if [ "$fail" -ne 0 ]; then
  echo "Bump SKILL.md, CHANGELOG.md, plugin.json, and the README badge to the same value." >&2
  exit 1
fi

echo "version in sync: $skill_version"
