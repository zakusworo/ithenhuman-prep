# iThenHuman-Prep

[![GitHub stars](https://img.shields.io/github/stars/zakusworo/ithenhuman-prep?style=social)](https://github.com/zakusworo/ithenhuman-prep/stargazers)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=flat-square)](LICENSE)
[![Version](https://img.shields.io/badge/version-2.0.0-green.svg?style=flat-square)](CHANGELOG.md)

A Claude Code / OpenCode **skill** that audits academic manuscripts for
similarity-detection risk before you submit to a journal. It finds the passages
likely to trigger text matches in the text-matching software journals use, sorts
them into risk tiers, and proposes legitimate revisions or the exclusion settings
the journal expects.

> **Disclaimer.** iThenHuman-Prep is an independent project. It is not affiliated
> with, endorsed by, or sponsored by Turnitin LLC. "iThenticate" and "Turnitin" are
> trademarks of Turnitin LLC, named here only to describe the similarity detectors
> this skill helps you prepare for (nominative fair use).

> **For legitimate academic prep only.** This skill catches accidental
> patchwriting, improves paraphrase quality, flags unintentional self-plagiarism,
> and configures exclusion settings. It is **not** a tool to evade detection on
> copied work. See [Ethical scope and limitations](#ethical-scope-and-limitations).

It is the text-match counterpart to the [`/humanizer`](https://github.com/blader/humanizer)
skill, which lowers the AI-writing signal. The two signals are independent in a
modern similarity report, so for a real submission you run both.

---

## Quick demo

The single most common similarity trap is **patchwriting**: keeping a source
sentence's skeleton and swapping a few words. Detectors match structure, so this
still flags.

```
Source:     "PVlib is a community-supported Python package for simulating
             photovoltaic energy systems."

Patchwrite: "PVlib is a community-maintained Python library for modelling
             photovoltaic power systems."          (still matches, skeleton intact)

Deep para.: "PVlib began as a Sandia National Laboratories MATLAB toolbox and was
             ported to Python by an open community. We use it for irradiance
             transposition, cell temperature, and DC power calculations."  (original)
```

The skill flags the patchwrite, explains why it matches, and drafts the deep
paraphrase.

---

## What the skill gives you over an ad-hoc prompt

- **It encodes how the detector actually works:** the roughly 8-word match floor,
  structural (not just verbatim) matching, the newer AI-paraphrase layer, and what
  is and is not in the corpus. You do not re-explain all of that to a chat window
  every time.
- **Consistent tiering.** Every suspect passage gets the same RED, YELLOW, or GREEN
  rubric, so two passes over the same draft agree with each other.
- **A maintained checklist.** The pre-submission checklist runs identically every
  time.
- **It pairs with the AI-writing signal.** Modern detectors also flag likely
  AI-generated prose on a separate layer. The companion
  [`/humanizer`](https://github.com/blader/humanizer) skill targets that signal,
  working from Wikipedia's [*Signs of AI writing*](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing),
  the canonical catalogue of LLM tells. This skill deliberately stays on the
  orthogonal text-match axis.
- **It refuses to launder copied work.** The ethical scope is baked in, not left to
  the prompt of the day.

---

## Installation

### Claude Code

```bash
git clone https://github.com/zakusworo/ithenhuman-prep ~/.claude/skills/ithenhuman-prep
```

### Claude Code plugin (one line)

```
/plugin marketplace add zakusworo/ithenhuman-prep
/plugin install ithenhuman-prep@zakusworo-skills
```

### OpenCode

```bash
mkdir -p ~/.config/opencode/skills
git clone https://github.com/zakusworo/ithenhuman-prep ~/.config/opencode/skills/ithenhuman-prep
```

### Cursor

Copy `SKILL.md` into your project's rules directory (for example
`.cursor/rules/ithenhuman-prep.mdc`), or paste its contents into a custom rule.

### Hermes

Hermes is an agent platform with a skills directory. Drop `SKILL.md` into it and the
skill appears automatically as `/ithenhuman-prep`, with no registration needed:

```bash
mkdir -p ~/.hermes/skills/writing/ithenhuman-prep
curl -o ~/.hermes/skills/writing/ithenhuman-prep/SKILL.md \
  https://raw.githubusercontent.com/zakusworo/ithenhuman-prep/main/SKILL.md
```

### Manual

Download `SKILL.md` and drop it into your agent's skills directory as
`ithenhuman-prep/SKILL.md`. The skill is a single self-contained Markdown file, with
nothing to build or install.

---

## Usage

Once installed, trigger it in Claude Code:

```
/ithenhuman-prep
```

or in plain language:

> "Audit this manuscript for similarity risk before I submit it to [journal]."

Point it at a manuscript (a path, pasted text, or an open file). It will:

1. Read the document end to end.
2. Scan section by section for the high-risk patterns.
3. Classify each finding into Tier 1, 2, or 3.
4. Draft revisions for the Tier 1 and Tier 2 passages.
5. Produce an audit report and run the pre-submission checklist.
6. On request, write a revised draft to a **new** file (the original is never edited).

### Voice and prior-work calibration

You can hand the skill a writing sample so revisions read in your own voice, and your
prior papers so it can catch text you reused from your own earlier work:

> "Audit this manuscript. Match my style from `samples/my_paper.md`, and check it
> against my prior paper at `prior/thesis_ch3.md`."

Without a sample, revisions stay in a neutral, discipline-appropriate academic voice.

---

## How it works

A detector fingerprints your document into overlapping word sequences (shingling)
and compares the hashes against its corpus. Three facts drive everything this skill
does:

- **Short-match floor of about 8 words.** Anything shorter rarely appears in the
  report, so brief technical phrases are safe on their own.
- **It matches structure, not just verbatim text.** Synonym-swapping a borrowed
  sentence still matches. This is the patchwriting trap.
- **The corpus is huge and includes your own prior work.** Publisher databases,
  paywalled journals, thesis repositories, archived web pages, and previously
  submitted documents, including your own preprints.

A separate layer flags likely AI-generated prose and the residue that mechanical
humanizer tools leave behind. That is why this skill pairs with `/humanizer` rather
than replacing it.

---

## The three risk tiers

| Tier | Meaning | Examples | Action |
|------|---------|----------|--------|
| 🔴 **TIER 1** | Must rewrite | Verbatim source text without quotes; reused own text without self-cite; patchwritten paragraphs | Deep paraphrase or replace with original analysis |
| 🟡 **TIER 2** | Paraphrase or cite | Standard model descriptions; regulatory text; equation explanations; boilerplate statements | Reframe in your own words and cite; accept unavoidable matches |
| 🟢 **TIER 3** | Acceptable or excludable | References list; quoted text; sub-8-word terms; cited standard tables | Leave as is; configure exclusion settings on submission |

Full criteria, revision strategies, and the exclusion-settings playbook are in
[`SKILL.md`](SKILL.md).

---

## Output format

The skill returns a structured report:

1. **Summary:** overall risk (low, medium, or high), the top three highest-risk
   passages, recommended exclusion settings, and whether to also run `/humanizer`.
2. **Tier-classified findings:** location, tier, why it matches, the at-risk text,
   and a suggested revision.
3. **Pre-submission checklist:** each item marked pass, needs attention, or fail.
4. **Optional revised manuscript:** written to a new file, original preserved.

---

## Demo: AI-generated text, audited

The three paragraphs below were generated **100% by an LLM**: the fluent, generic
academic prose that scores high on both the AI-writing and the similarity signal.
Running `/ithenhuman-prep` on them produced the audit below.

**Overall risk: HIGH.** P1 is a Tier 1 rewrite; P2 and P3 are handled by citation and
exclusion. All three also carry AI tells, so `/humanizer` should be run as well.

| # | Passage (excerpt) | Tier | Why a detector would flag it | Action |
|---|-------------------|------|------------------------------|--------|
| **P1** | *"PVsyst is widely regarded as the industry-standard software..."* | 🔴 **1** | Generic vendor or library description: the sentence skeleton matches hundreds of PV papers and the vendor's own marketing copy | Deep paraphrase: tie it to your version, site, and components |
| **P2** | *"...the Hay-Davies transposition model was employed to estimate..."* | 🟡 **2** | Textbook description of a standard model; near-identical wording recurs across the transposition literature | Reframe to your usage and parameters, add a citation; accept the residual match |
| **P3** | *"...declare that they have no known competing financial interests..."* | 🟢 **2 to 3** | Near-universal funding and conflict-of-interest boilerplate; matches thousands of papers but is excludable | Keep the standard statements in their own paragraphs; make the acknowledgement specific; exclude by section |

### Before and after

**P1, Tier 1 (must rewrite)**

> **Before (AI):** "PVsyst is widely regarded as the industry-standard software for the simulation of photovoltaic energy systems. It is a powerful and comprehensive tool that enables researchers and engineers to model, analyze, and optimize the performance of solar power plants with a high degree of accuracy. By leveraging its extensive database of meteorological data and component specifications, users can obtain reliable estimates of annual energy yield."
>
> **After (deep paraphrase):** "We ran every yield simulation in PVsyst 7.4. Hourly irradiance for the study site came from the bundled Meteonorm 8 dataset, and the array model used the datasheet parameters of the 540 Wp bifacial modules and 50 kW string inverter we installed. PVsyst was preferred over a scripted transposition because its near-shading scene editor reproduced the parapet and HVAC obstructions on the rooftop."

Vocabulary, sentence order, and skeleton all differ from the generic description, and
every clause is pinned to what this paper actually did, so there is no n-gram for the
detector to match.

**P2, Tier 2 (paraphrase and cite)**

> **Before (AI):** "In this study, the Hay-Davies transposition model was employed to estimate the global irradiance incident on the tilted plane of the photovoltaic array. This model decomposes the diffuse component of solar radiation into isotropic and circumsolar parts, thereby providing a more accurate representation of the sky radiance distribution compared to the simple isotropic model."
>
> **After:** "We transposed the measured horizontal irradiance onto the array plane with the Hay-Davies model (Hay and Davies, 1980), evaluated at the installed tilt of 15 degrees and azimuth 5 degrees west of north. Its anisotropy index, computed from the hourly beam transmittance in our dataset, weights the circumsolar diffuse term. That is why we preferred it to a plain isotropic assumption under the partly clouded sky at the study site."

The model is standard, so the citation is mandatory; the residual match on the model
name is acceptable once the editor sees it is properly cited.

**P3, Tier 2 to 3 (cite or exclude)**

> **Before (AI):** "The authors would like to express their sincere gratitude to the institution for its invaluable support. This research did not receive any specific grant from funding agencies in the public, commercial, or not-for-profit sectors. The authors declare that they have no known competing financial interests or personal relationships that could have appeared to influence the work reported in this paper."
>
> **After.** *Acknowledgement (made specific):* "We thank [host institution] for access to the rooftop test site and the irradiance logger used in this study." *Funding and competing-interests statements:* keep the standard wording, but place each in its own short paragraph so an exclude-sections setting can drop it from the similarity count.

The acknowledgement is now original. The funding and conflict statements are
deliberately left standard, because rewriting boilerplate adds no value and the
wording is near-unavoidable, and they are handled by exclusion settings rather than
paraphrase.

> Specifics in the "after" passages (site, module ratings, software versions) are
> illustrative. They show the technique of pinning generic prose to concrete details.
> Replace them with your own.

---

## Ethical scope and limitations

This skill helps with legitimate pre-submission preparation:

- Detecting accidental patchwriting in your own writing
- Improving paraphrase quality so the sentence is genuinely yours
- Catching unintentional self-plagiarism from prior work
- Configuring the exclusion settings your journal expects
- Reducing false-positive matches on standard technical language

It does **not** help evade detection on text copied from another author, disguise
AI-generated content (disclose AI assistance per ICMJE and publisher policy), remove
citations that are needed, or hide self-plagiarism that should be disclosed. If an
audit reveals copied work that needs proper attribution or removal, the skill says so
plainly rather than laundering it.

**Limitation.** No local tool can reproduce a commercial detector's similarity score,
because the score depends on a proprietary corpus this skill has no access to. The
audit is a reasoning-based risk estimate, not a number from the real engine. Treat it
as guidance for revision and submission settings, not as a guaranteed result.

---

## References

The skill is built from publicly documented detector behavior and the published
literature, including: public vendor documentation and guides for academic
similarity-check services; vendor announcements on AI-writing and paraphrase
detection; publisher similarity-check corpus documentation; Weber-Wulff et al.
(2023); Canyakan (2025); Ibrahim, Al Otaibi and Sibai (2025); and academic-integrity
guidance from university research and writing offices. Full list in
[`SKILL.md`](SKILL.md#reference).

For the orthogonal AI-writing signal, the axis the companion
[`/humanizer`](https://github.com/blader/humanizer) skill addresses, see Wikipedia's
[*Signs of AI writing*](https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing),
the canonical field guide that catalogues the tells of LLM-generated text. It explains
that LLMs "use statistical algorithms to guess what should come next", which makes them
regress toward common patterns. Other AI-writing-cleanup tools build on the same guide.

---

## Version history

See [`CHANGELOG.md`](CHANGELOG.md). Current: **v2.0.0**.

---

## Contributing

Issues and PRs are welcome. See [`CONTRIBUTING.md`](CONTRIBUTING.md). If you are an AI
coding agent working in this repo, read [`AGENTS.md`](AGENTS.md) and
[`CLAUDE.md`](CLAUDE.md) first.

---

## License

[MIT](LICENSE), Zulfikar Aji Kusworo, 2026.
