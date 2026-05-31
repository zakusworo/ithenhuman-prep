# CLAUDE.md

## What this is

iThenHuman-Prep is a single-file Claude Code / OpenCode skill (`SKILL.md`) that audits
academic manuscripts for similarity-detection risk before journal submission. It is
LLM-driven and pure Markdown: no build, no dependencies, no detector engine. Local
code cannot reproduce a commercial detector's proprietary corpus, so the audit is
reasoning-based, not regex-based.

## Repository structure

- `SKILL.md`: the product. The audit pipeline, calibration, risk tiers, and revision
  guidance. Source of truth.
- `README.md`: public docs. Badges, install per platform, the demo, ethical scope,
  references.
- `AGENTS.md`: entry point for non-Claude agents (OpenCode, Codex, and others).
- `CHANGELOG.md`: version history.
- `plugins/ithenhuman-prep/`: bundled plugin (a generated copy of `SKILL.md` plus a
  manifest). Generated, not hand-edited.
- `scripts/`: maintenance and CI helpers.
- `.github/workflows/`: markdownlint and skill-check CI.

## How to make changes

- Edit `SKILL.md` directly. Bump the `version:` in its frontmatter.
- Add a dated `## [X.Y.Z]` entry to `CHANGELOG.md`, and update the README version
  badge to match.
- Run `bash scripts/sync-plugin-skill.sh` to refresh the bundled copy and the plugin
  manifest version.
- Run `bash scripts/check-version-sync.sh` to confirm the versions agree. CI runs the
  same check.

## House style

- No em dashes or en dashes. Use commas, colons, parentheses, or separate sentences.
- Keep brand references minimal and descriptive. Name a specific detector only where
  factually necessary, and keep the trademark disclaimer intact.
- Legitimate academic prep only. Never suggest a way to evade detection on copied
  work, and never claim a local algorithm reproduces a real similarity score.

## Architecture of the skill

The audit pipeline: optional voice and prior-work calibration, then a
section-by-section scan, then per-passage risk-tier classification (high, medium, or
low), then a legitimate-revision or exclusion-setting recommendation, then a
self-audit, then a formatted report.

## Compatibility

Works across Claude Code, OpenCode, Cursor, and Hermes. The frontmatter uses the
common name and description schema.
