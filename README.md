# Hone

A work process for any larger piece of work: documents, templates, code, studying.
Works with AI, with people, or alone on paper.

```
1 Clarify -> 2 Build -> 3 Check -> 5 Anchor -> 1 Clarify (new baseline)
                          3 Check <-> 4 Refine  (touch-up loop; big change -> restart at 1, work so far = input)
```

- **Five phases:** Clarify (goal, questions, plan), Build, Check (maker, then owner), Refine, Anchor (lessons, commit, pull the baseline along).
- **Two roles:** owner decides and accepts, maker builds. Alone, you wear both hats.
- **One hard rule (5.4):** the maker never changes the process; it proposes, the owner says "yes".

## Contents

| File | What |
|---|---|
| `hone.pdf` | the manifesto (human version); `hone-llm.md` is attached inside the PDF |
| `src/hone-llm.md` | machine-readable rules for an AI maker |
| `skill/hone/SKILL.md` | the same rules as a Claude Code skill |
| `src/` | LaTeX sources (need the templates from [hone-docs](https://github.com/JakobGoelden/hone-docs)) |

## Install the skill

```bash
git clone https://github.com/JakobGoelden/hone.git
cd hone && ./install.sh
```

Links `skill/hone` to `~/.claude/skills/hone` (an existing folder is backed up first). Start with `/hone` or "work by the Hone process".

## Build the PDF

Install [hone-docs](https://github.com/JakobGoelden/hone-docs) first, then:

```bash
cd src && pdflatex hone.tex && pdflatex hone.tex
```

Read the attached rules: `pdfdetach -saveall hone.pdf`.

## License

[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) (copyleft), plus:
internal use is free for anyone, also commercially; any other use needs the author's written consent.
Details in [LICENSE](LICENSE). This is not legal advice.
