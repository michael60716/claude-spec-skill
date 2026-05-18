# spec — a Claude Code spec-and-build skill

A build-discipline skill for [Claude Code](https://docs.claude.com/en/docs/claude-code).
Turns any non-trivial build / create / implement / produce / fix task into a
**verified** deliverable — with "done" defined *before* work starts and proven
*with evidence* before it's called finished.

It is **not** a strategy tool. Use it for making things; use a decision skill
for *whether/which/should*.

## What it does

Auto-selects one of three lanes by task size:

- **LIGHTWEIGHT** (`quick:` or genuinely small): intent → what → input/output
  example → 3–5 atomic done-criteria → build → verify with real evidence.
- **EXECUTION**: multi-step build with a checkable "done" but no formal
  blueprint — echo + reverse-engineer wants → atomic criteria → quick
  pre-mortem → build with inline verification → re-read gate.
- **FULL SPEC**: multi-file / integration / business-logic / irreversible work
  — requirements → pre-mortem (ranked failure modes) → test design across 5
  layers (incl. "looks right but isn't" detection) → architecture options →
  acceptance criteria → approval gate → build protocol.

Four disciplines are enforced in every lane: **intent echo**, **deliverable
manifest** (every explicit sub-task tracked), **atomic criteria** (one binary
probe each), and **inline-evidence verification** (the phrases "should work",
"looks good", "no issues" are banned as proof) plus a final verbatim re-read
of the original request.

## Install

```bash
git clone https://github.com/michael60716/claude-spec-skill.git
cd claude-spec-skill
bash install.sh
```

Then restart Claude Code. Type `/` and you should see `/spec`.

Manual install: copy the `spec/` folder into `~/.claude/skills/`.

## Usage

```
/spec build a CSV-to-JSON converter with schema validation
/spec quick: a shell script that backs up ~/notes to a dated tarball
```

Or just ask to build/produce/fix something non-trivial — it triggers itself.

## License

MIT — see [LICENSE](LICENSE).
