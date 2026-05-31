# AGENTS.md

Guidance for AI coding agents (Claude Code, Codex, Cursor, and similar) working in
this repository.

## What this repo is

A Claude Code / OpenCode skill implemented entirely as Markdown. The runtime artifact
is `SKILL.md`: the agent reads its YAML frontmatter (metadata plus allowed tools)
followed by the auditor prompt. There is no build step and no code to run. The skill
is LLM-driven, because no local engine can reproduce a commercial similarity
detector's corpus matching.

## Key files

- `SKILL.md`: the skill itself. YAML frontmatter (`name`, `version`, `description`,
  `license`, `compatibility`, `allowed-tools`) followed by the auditor prompt: how
  similarity detectors work, the calibration mechanism, the three risk tiers, the
  audit process, revision strategies, the exclusion-settings playbook, the
  pre-submission checklist, and the output format. This is the source of truth.
- `README.md`: for humans. Installation, usage, a summary of the tiers, the demo, and
  the ethical scope.
- `CLAUDE.md`: orientation for Claude Code working in this repo.
- `CHANGELOG.md`: version history.
- `CONTRIBUTING.md`: contribution guidelines and the ethical line for this project.
- `plugins/ithenhuman-prep/`: the bundled plugin (a generated copy of `SKILL.md` plus
  a plugin manifest). Do not hand-edit the copy; regenerate it with
  `scripts/sync-plugin-skill.sh`.

## The maintenance contract

`SKILL.md`, `README.md`, and `CHANGELOG.md` must stay in sync. When you change
behavior or content:

- Risk tiers and process: the skill defines three tiers (RED, YELLOW, GREEN) and a
  fixed audit and output process. If you change a tier's criteria, the audit steps,
  or the output format, update the matching summary in `README.md` in the same change.
- Version: the `version:` field in `SKILL.md` frontmatter, the latest heading in
  `CHANGELOG.md`, the README version badge, and
  `plugins/ithenhuman-prep/.claude-plugin/plugin.json` must all agree. CI enforces
  this with `scripts/check-version-sync.sh`. Bump them together.
- Bundled copy: after editing `SKILL.md`, run `scripts/sync-plugin-skill.sh` so the
  bundled plugin copy matches. CI fails if it drifts.
- Date stamp: `SKILL.md` ends with a `Skill last updated:` line. Update it when you
  change the skill's substance.

## House style

- No em dashes or en dashes. Use commas, colons, parentheses, or separate sentences.
  This is enforced as house style, since em-dash overuse is itself an AI-writing tell.
- Minimize brand references. Describe the target as "similarity detectors" or
  "text-matching tools". Name a specific product only where it is factually necessary,
  and keep the trademark disclaimer intact.
- Keep claims about detector behavior grounded in cited sources. If you update a
  figure, update the reference and the date stamp too.
- Do not weaken the ethical scope. The skill must keep refusing to launder copied work
  or to disguise AI text against disclosure policy.
