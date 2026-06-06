# Refinement Skill for All Plans

Cursor Agent skill that refines **any** implementation plan through 3 iterations: headless brainstorm → LensTemper review → tri-plan merge.

**Live docs:** https://refinement-skill-for-all-plans.pages.dev  
**GitHub:** https://github.com/klsteele64-tech/refinement-skill-for-all-plans

## Install (user-level — all projects)

```bash
git clone https://github.com/klsteele64-tech/refinement-skill-for-all-plans.git
./scripts/install-to-cursor.sh
```

Or copy manually:

```bash
mkdir -p ~/.cursor/skills/refinement-for-all-plans
cp skill/* ~/.cursor/skills/refinement-for-all-plans/
```

## Install (single repo)

```bash
mkdir -p .cursor/skills/refinement-for-all-plans
cp -R skill/* .cursor/skills/refinement-for-all-plans/
cp cursor/hooks/on-plan-created.sh .cursor/hooks/
# Merge cursor/hooks.example.json into .cursor/hooks.json
cp cursor/rules/refinement-for-all-plans.mdc .cursor/rules/
mkdir -p docs/plans/refinement
```

## Requirements

- [LensTemper](https://github.com/klsteele64-tech) skill pack at `~/.cursor/skills/lens-temper/` (for review iterations)
- Cursor hooks enabled for `postToolUse` on `CreatePlan` (optional but recommended)

## Usage

Say **"create plan"** or approve a plan from Plan mode. After initial plan approval, the skill runs **3 refinement iterations** and writes artifacts to:

`docs/plans/refinement/<yyyy-mm-dd>-<feature-slug>/`

Final outputs: `final-plan.md`, `REFINEMENT_SUMMARY.md`

## License

MIT
