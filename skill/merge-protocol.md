# Tri-Plan Merge Protocol

Combine three inputs into one refined implementation plan per iteration.

## Inputs

| Input | Path |
|-------|------|
| Baseline plan | `plan-in` (`iter-0-baseline.md` or previous `iter-<N-1>-merged.md`) |
| Brainstorm critique | `iter-<N>-brainstorm.md` |
| LensTemper synthesis | `iter-<N>-lenstemper/synthesis.md` |

## Extraction rules

### From LensTemper synthesis

Extract in priority order:

1. **Critical Issues** — must be addressed in merged plan unless explicitly deferred in synthesis
2. **Synthesis Decisions** with `accepted` — apply recommended plan changes
3. **Important Improvements** where decision is `accepted` or unset
4. **Recommended plan changes** section (if present)
5. Ignore findings marked `rejected` or `downgraded` unless brainstorm independently raises the same issue as critical

### From brainstorm critique

Extract:

1. **Suggested plan changes (non-binding)** — apply when synthesis did not reject the same concern
2. **Alternative approaches** — adopt recommended alternative when it resolves a synthesis critical issue or fills a gap synthesis missed
3. **Gaps and assumptions** — add missing tasks or acceptance criteria when material

## Conflict resolution

| Conflict | Resolution |
|----------|------------|
| Synthesis `accepted` vs brainstorm suggestion | Synthesis wins |
| Synthesis `rejected` vs brainstorm critical gap | Keep rejection unless brainstorm cites concrete codebase evidence synthesis missed |
| Scope expansion (brainstorm adds feature) | Reject unless synthesis marked a critical gap requiring it |
| Task ordering disagreement | Prefer synthesis when lens is implementation or architecture; otherwise preserve baseline order with noted rationale |

## Output format

Write `iter-<N>-merged.md` using the writing-plans header with refinement iteration note.

## Merge checklist

Before saving:

- [ ] Every synthesis **Critical Issue** is addressed, deferred with rationale, or marked out of scope with reason
- [ ] Every synthesis **accepted** decision has a corresponding plan edit
- [ ] Brainstorm gaps not covered by synthesis are evaluated; material ones are added
- [ ] Scope matches original intent (no unrequested feature creep)
- [ ] Plan header and task checkbox format preserved
- [ ] File paths in tasks remain exact and valid

## Stability check

If under ~5% substantive change vs `plan-in`, note **diminishing returns**. Continue remaining iterations unless the user asked to stop early.
