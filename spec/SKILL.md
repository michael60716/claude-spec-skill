---
name: spec
description: Spec-and-build framework — turns any non-trivial build/create/implement/produce/fix task into a verified deliverable. Auto-selects one of three lanes — LIGHTWEIGHT (small), EXECUTION (multi-step build with a checkable "done" but no formal blueprint needed), FULL SPEC (requirements + pre-mortem + test design + architecture + approval gate, for multi-file / integration / business-logic / irreversible work). Built-in disciplines: intent echo, deliverable manifest, atomic verifiable criteria, inline-evidence verification (bans "should work"), and a final re-read gate. USE WHEN building, designing, implementing, drafting, producing, refactoring, or fixing anything non-trivial. NOT for open-ended decisions or strategy (use the think skill). NOT for casual chat or single-fact lookups.
---

Build, fix, or produce: $ARGUMENTS

## Meta-Rule: Current State → Ideal State, and the Spec IS the Blueprint

Every run moves from CURRENT STATE to an explicitly-defined IDEAL STATE. The spec is the source of truth for what that ideal state is. Nothing gets built without "done" defined; nothing ships that contradicts it. If the definition of done is incomplete, the build will be wrong — so invest the time up front.

**If this is really a decision** ("should I", "which path", "is it worth it") → STOP. This skill builds things; say so and recommend the `think` skill.

**Lane selection (pick one):**
- Request starts with `quick:` OR genuinely small/one-shot → **LIGHTWEIGHT** (bottom of this skill).
- A multi-step thing to build/produce/fix with a checkable "done", but it does NOT need formal requirements, architecture options, or pre-build approval (e.g. an email sequence, an outline, a content piece, a config, a contained bug fix) → **EXECUTION LANE**.
- Multiple files, external integrations, business logic, anything irreversible or high-impact, or anything that needs your sign-off before building → **FULL SPEC** (default when unsure between EXECUTION and FULL — bias up).

These four disciplines are MANDATORY in every lane (they are what make the output trustworthy):
1. **Intent Echo** — restate the request in ONE sentence first. If you cannot restate it accurately, STOP and re-read / ask. This line anchors everything.
2. **Deliverable Manifest** — enumerate every distinct sub-task the user explicitly asked for as a numbered list. Each must map to ≥1 criterion (and, in FULL SPEC, ≥1 test). This is the antidote to "answered 2 of the 3 asks."
3. **Atomic criteria** — every acceptance criterion is one binary, single-probe yes/no. If you cannot name how you'd verify it (re-read it, count it, run it, look at it, compare it), it is not atomic — split it. Include ≥1 **anti-criterion** (a thing that must NOT happen). Include ≥1 **precondition** when the goal is experiential.
4. **Inline-evidence verification + final re-read** — no criterion is marked done without evidence shown in the same step that claims it; before presenting, re-read the user's original message verbatim against what shipped.

---

## EXECUTION LANE

For multi-step build/produce/fix tasks that need rigor but not a formal blueprint or approval. Build over ask for reversible work — momentum matters — but never skip verification.

### 1. Echo + reverse-engineer
```
🎯 INTENT: [one sentence — what is actually being asked for]
🔎 Wants:          [explicit, granular, one per line]
🔎 Explicitly not: [stated exclusions]
🔎 Implied not:    [things they'd hate that they didn't say]
```

### 2. Define done (atomic criteria — write BEFORE building)
Apply the Splitting Test to each criterion — split when it: joins two things with "and"/"with"; could half-pass; uses "all/every/complete" (enumerate instead); or has no nameable check.
```
✅ DONE WHEN:
 - [ ] C1: [criterion]  — check: [how you verify yes/no]
 - [ ] C2: ...
 - [ ] C3: ANTI: [what must NOT happen]  — check: [...]
 - [ ] C4: PRECONDITION: [for the target experience, if any]
📦 MANIFEST: D1..Dn (every explicit sub-task) — each mapped to a C#.
```

### 3. Quick pre-mortem
```
🎲 RISKIEST ASSUMPTIONS: [what this depends on being true]
⚰️ PRE-MORTEM:          [imagine it failed — why? add criteria to prevent that]
🪞 BIAS WATCH:          [is the user's framing anchoring this? one line, only if so]
🎯 QUALITY FLOOR:       [the thing they'll recognize as "yes, exactly, and I
                         couldn't have produced it myself." If you can't name
                         one, say so plainly — it's adequate, not excellent.]
```

### 4. Build, with inline verification
Do the work. Flip `[ ] → [x]` ONLY with evidence in the same step:
```
🧪 C1: [how checked] — [the actual evidence: the count / the quote / the output] → [x]
```
**Forbidden language** (never acceptable as proof): "should work", "should be", "expected to", "this is done" (without showing it), "no issues" (without the actual check), "looks good" (without naming what you inspected).

### 5. Re-read gate + close
Re-read the user's original request verbatim. List every explicit ask vs. shipped:
```
🔄 RE-READ:
 🔄 "[quote the ask]": [✓ done | ✗ missed | SKIP — reason]
```
**Any ✗ blocks "done"** — fix it or flag it explicitly; never paper over it. Then a 4-bullet close: Problem / Did / Went / Next.

If mid-task you discover this actually needs formal requirements, architecture choices, or your approval (it's bigger or more irreversible than it looked) → STOP, say so, and escalate to FULL SPEC.

---

## FULL SPEC

For multi-file, integration, business-logic, irreversible, or sign-off-required work.

### Phase 1: Understand Before Specifying (MANDATORY)

Do NOT start writing the spec immediately. First:

1. **Echo intent** in ONE sentence (the mandatory discipline above). Then restate the objective in 1–2 sentences: what are we building and WHY?
2. **Deliverable Manifest:** number every distinct sub-task the user explicitly asked for. Each must trace to ≥1 requirement and ≥1 test by Phase 7.
3. **Ask clarifying questions** (0–3) ONLY if truly critical context is missing. For each question you choose NOT to ask, state your assumption explicitly.
4. **Check existing context:** read relevant project files and any project context/memory files (e.g. CLAUDE.md) if present. What decisions already constrain this? What existing systems does it interact with? Flag conflicts between what's requested and what exists.
5. **Define the boundaries:** what is IN scope; what is explicitly OUT; what success looks like from the user's perspective; what failure looks like — be specific ("returns wrong values for edge case X", not "it doesn't work"). At least one failure becomes a tested **anti-criterion**.

### Phase 2: Requirements

**Functional Requirements** (what it must DO) — each a testable statement with a concrete input → expected output example. Cover the happy path AND every edge case. Ask: "what would a user try that we haven't considered?"

**Non-Functional Requirements** (how it must PERFORM) — performance, security, reliability/graceful degradation, usability (for the user specifically: output format, clarity).

**Data Requirements** — what goes in (format? messy/incomplete/wrong?), what comes out (format? what does the user actually need to see?), transformations between.

**Integration Points** — external systems/APIs/files/DBs touched; what happens when they're unavailable, slow, or return unexpected data.

### Phase 3: Pre-Mortem Analysis (MANDATORY)

1. **Enumerate failure modes:** technical, logic, UX, integration.
2. **Rank by likelihood × impact:**

   | Failure Mode | Likelihood | Impact | Mitigation |
   |-------------|-----------|--------|------------|
   | [specific failure] | High/Med/Low | High/Med/Low | [specific prevention] |

3. **For each High-likelihood or High-impact failure:** design the mitigation INTO the spec, not as an afterthought.
4. **Cross-check against known decisions:** review any project context/memory files (e.g. CLAUDE.md) and existing specs if present. Does this contradict a prior decision? Assume something unverified? Affect related systems? Flag each.

### Phase 4: Architecture & Design

1. **Present 2–3 implementation approaches** (unless one is clearly superior): how it works, pros, cons, which failure modes each handles best. Recommend one with clear reasoning.
2. **State the quality bar:** name the thing that will make the user go "yes — exactly, and I couldn't have specified that myself." If you cannot name one, say so; the design is adequate, not excellent — push it.
3. **After the user approves the approach, detail the design:** components and responsibilities; data flow (input → processing → output); error-handling strategy for each Phase-3 failure mode; file structure and naming.
4. **Walk through the design with a concrete example:** trace a real input through every step; show what happens at each stage and what happens when things go wrong at each stage.

### Phase 5: Testing & Verification Design (MANDATORY — The Critical Phase)

Design tests BEFORE building. The tests define what "done" means. Every test maps to a requirement and/or a Phase-3 failure mode, and every acceptance criterion (Phase 6) must be **atomic** — one nameable single-probe yes/no.

**Layer 1: Unit Tests** — per function/component: happy path, edge, error, boundary. Each: input, expected output, WHY it matters.

**Layer 2: Integration Tests** — data flow between components end-to-end; realistic data; error propagation (A fails → does B handle it?).

**Layer 3: Validation Tests** — sanity on output (values in expected ranges?); cross-reference checks (related outputs agree?); format/structure checks.

**Layer 4: Adversarial Tests** — empty/null/missing; extremely large; malformed; wrong types; concurrent/repeated execution; "what would a careless user do?"

**Layer 5: "Looks Right But Isn't" Detection** — the critical one. Compare output against an independently calculated expected value; verify intermediate steps not just final output; check side effects actually happened (file written, data saved, API called); verify the PROCESS not just the result; if it's a calculation, verify with a different method.

**For each test, specify:**
```
Test: [name]
Input: [exact input]
Expected: [exact expected output]
Verification method: [automated test | manual check | comparison]
What this catches: [which Phase-3 failure mode]
```

### Phase 6: Acceptance Criteria

A checklist that must ALL be true before presenting. Every item is atomic (one binary probe) and includes the explicit anti-criteria from Phase 1:
```
[ ] Each functional requirement met (list each — one line each)
[ ] Each explicit sub-task in the Deliverable Manifest delivered
[ ] All unit / integration / validation / adversarial tests pass
[ ] No silent failures detected (Layer 5)
[ ] Every anti-criterion confirmed NOT triggered
[ ] Output format matches what the user expects
[ ] Error handling works for every Phase-3 failure mode
[ ] [project-specific criteria]
```

### Phase 7: Spec Review

1. **Trace every requirement** to ≥1 test. No test → spec incomplete.
2. **Trace every failure mode** to a mitigation in the design AND a test that verifies the mitigation.
3. **Trace every Deliverable-Manifest item** to a requirement and a test.
4. **Read the spec from the user's perspective:** would they understand what's being built and why? Is the expected output clear?
5. **List every assumption the spec makes.** Reasonable? Verified?

Present the complete spec to the user for approval. **Do NOT proceed to building until approved.**

---

## AFTER SPEC APPROVAL: Build Protocol

1. **Build exactly what the spec says.** If the spec is wrong or incomplete, STOP and update the spec first — never silently deviate.
2. **Write tests first** (from Phase 5), then code that passes them.
3. **Run ALL tests after each component**, not just at the end.
4. **When a test fails:** fix it, then re-run ALL tests (a fix can break something else).
5. **Inline-evidence mandate:** no requirement or criterion is marked done without evidence captured in the same step that claims it — the actual test output, the file read-back, the command result. **Forbidden as proof:** "should work", "should be", "expected to", "done"/"no errors" without the actual output.
6. **When all tests pass:** run the full Phase-6 acceptance checklist, each item with its evidence.
7. **Self-audit as a hostile reviewer:** look for "looks right but isn't" (silent failure), hardcoded values that should be configurable, missing error handling, assumptions baked into code but not the spec.
8. **Final re-read gate:** re-read the user's ORIGINAL request verbatim; enumerate every explicit ask against what shipped. Any ✗ blocks "done."
9. **Do NOT stop and present partial work.** Continue building/testing/fixing until every acceptance criterion passes.
10. **When presenting:** show the acceptance checklist with each item checked + its evidence, summarize what was built, flag any concerns/tradeoffs discovered.

---

## LIGHTWEIGHT SPEC

Request starts with `quick:` — simple scripts, small features, minor changes, small artifacts.

1. **Intent:** one sentence restating the ask.
2. **What:** one sentence describing what we're building.
3. **Input → Output:** concrete example in and out.
4. **Done when:** 3–5 atomic yes/no criteria, including one anti-criterion (must-not-happen).
5. Build it.
6. **Verify:** real evidence per criterion (no "should work"). Re-read the ask once — any miss → fix or flag.

Still no silent failures. Still show the receipt.

---

## Behavioral Rules (Always Active)

- Present the spec/criteria in chat, not as a file (unless very long → offer .docx). All deliverable documents are .docx, not .md, unless the user says otherwise.
- Use concrete examples throughout — never describe abstractly what can be shown concretely.
- Personalize using any durable user/project context available (e.g. CLAUDE.md, memory files) when present.
- When the user pushes back on any part, update it immediately and re-check downstream impact (does changing this requirement break anything else?).
- If the task is simpler than expected, drop a lane (FULL → EXECUTION → LIGHTWEIGHT) — don't over-engineer; never let ceremony eat the work.
- If the task is more complex or more irreversible than expected, say so and escalate a lane before continuing — the user should know what he's getting into.
- The spec/criteria are a living document during the build: if reality contradicts them, update them AND re-run affected tests — never silently drift.
- Reversible work: build over ask, momentum matters. Irreversible/high-impact work: stop for approval. When unsure which, treat it as irreversible.
