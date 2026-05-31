# Changelog

All notable changes to this skill are documented here. This project follows
[Semantic Versioning](https://semver.org/) and the
[Keep a Changelog](https://keepachangelog.com/) format.

## [2.0.0] - 2026-05-31

### Changed
- Renamed the project and skill to iThenHuman-Prep (slug `ithenhuman-prep`) to keep
  the tool's name independent of any vendor trademark. References to specific
  similarity detectors are now descriptive and minimal, and a trademark disclaimer
  was added.
- Reworked the prose to remove em dashes and en dashes as a house-style rule, since
  em-dash overuse is itself an AI-writing tell.

### Added
- Voice and prior-work calibration: supply a writing sample so revisions read in your
  own voice, and supply prior papers so the skill can flag reused self-text.
- A self-audit step in the audit loop (identify, draft, self-audit, finalize).
- Plugin packaging: a Claude Code marketplace manifest and a bundled plugin, for
  one-line install.
- Repository tooling: a version-sync check, a plugin-copy sync script, markdownlint
  and skill-check GitHub Actions, a pull-request template, `CLAUDE.md`, and
  `.gitattributes`.

## [1.0.0]

### Added
- Initial release of the pre-submission similarity-audit skill, covering: how
  similarity detectors work (n-gram fingerprinting, the short-match floor, structural
  matching, corpus composition, and the AI-writing detection layer); three risk tiers
  for classifying suspect passages; a section-by-section audit process; legitimate
  revision strategies; an exclusion-settings playbook; a high-risk pattern catalog by
  domain; a pre-submission checklist; a structured output format; and an explicit
  ethical scope.
- `README.md`, `AGENTS.md`, `CONTRIBUTING.md`, and an MIT `LICENSE`.
