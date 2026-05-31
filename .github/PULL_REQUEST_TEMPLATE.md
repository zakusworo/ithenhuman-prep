## Summary

<!-- What does this change and why? -->

## Checklist

- [ ] `bash scripts/check-version-sync.sh` passes (SKILL.md, CHANGELOG, and plugin.json agree)
- [ ] If I edited `SKILL.md`, I ran `bash scripts/sync-plugin-skill.sh` to refresh the bundled copy
- [ ] If I added or changed a risk check, it is documented in `SKILL.md` with a clear tier and a legitimate revision or exclusion-setting recommendation
- [ ] I considered false positives: common phrasing, methods boilerplate, and properly cited quotations that should not be flagged have carve-outs
- [ ] Any factual claim about detector behavior (corpus, exclusions, scoring) cites a source
- [ ] No em dashes or en dashes (house style)
- [ ] The change preserves the ethical boundary: legitimate prep only, never detection evasion on copied work
- [ ] `CHANGELOG.md` entry added under a dated `## [X.Y.Z]` heading, and the `SKILL.md` version bumped
