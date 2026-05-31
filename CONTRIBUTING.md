# Contributing

Thanks for your interest in improving iThenHuman-Prep. This is a single-file Markdown
skill, so contributing is mostly careful prose editing, with no toolchain to set up.

## Ground rules

This project has a hard ethical line. Contributions are welcome that:

- Improve detection of accidental patchwriting and unintentional self-plagiarism
- Sharpen paraphrase-quality guidance and the tier rubric
- Update facts about how similarity detectors work, with a source
- Add legitimate exclusion-settings or pre-submission guidance
- Fix typos, broken links, or out-of-sync docs

Contributions will be rejected if they turn the skill into an evasion tool, that is,
anything that helps disguise copied text, hide AI-generated content against disclosure
policy, or strip citations that are required. See the "Ethical scope and limitations"
section of the README and the end of `SKILL.md`.

## How to contribute

1. Open an issue first for anything beyond a typo, so we can agree on the change.
2. Fork and create a branch.
3. Make your edit. The source of truth is `SKILL.md`. Keep `README.md` and
   `CHANGELOG.md` in sync (see `AGENTS.md` for the maintenance contract).
4. If you change detector facts (corpus, match thresholds, detection rates), cite a
   source and update the reference list plus the `Skill last updated:` date in
   `SKILL.md`.
5. Bump the `version:` in `SKILL.md` frontmatter, add a `CHANGELOG.md` entry, and run
   `bash scripts/check-version-sync.sh`. If you touched `SKILL.md`, also run
   `bash scripts/sync-plugin-skill.sh`.
6. Open a pull request describing what changed and why.

## Style

- Write for an academic author preparing a real journal submission.
- Be specific and grounded; prefer concrete before-and-after examples.
- Keep the tone practical and non-promotional.
- No em dashes or en dashes (house style). Use commas, colons, or parentheses.
- Precision over recall: a finding that flags legitimately cited text, common
  phrasing, or standard methods boilerplate is a false positive. Carve those out.

## Reporting a problem

If the skill gives a wrong classification, a misleading paraphrase, or an inaccurate
claim about a detector, please open an issue with the input and the output you saw.
