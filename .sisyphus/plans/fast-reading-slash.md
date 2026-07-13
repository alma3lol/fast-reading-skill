# Fast Reading Slash Invocation

## TL;DR
> **Summary**: Add explicit `/fast-reading` slash-style invocation coverage to the existing fast-reading skill without changing formatting behavior.
> **Deliverables**:
> - `SKILL.md` mentions `/fast-reading` in routing description and invocation/body text
> - `README.md` documents `/fast-reading` in usage instructions
> - `examples/golden.md` includes a deterministic slash activation example
> - `scripts/validate.sh` requires slash invocation coverage
> **Effort**: Quick
> **Parallel**: NO
> **Critical Path**: Task 1 → Task 2 → Task 3

## Context

### Original Request
User asked how to make the skill work like caveman with `/fast-reading`, then asked to “update whatever is needed.”

### Interview Summary
- Target behavior: allow/discover `/fast-reading` invocation similar to caveman’s `/caveman` usage.
- Keep existing fast-reading Markdown-bold algorithm unchanged.
- Update all needed docs and validation, not runtime code.

### Metis Review (gaps addressed)
- Added guardrail to avoid inventing unverified `slash:` metadata.
- Added explicit acceptance checks for `/fast-reading` in `SKILL.md`, `README.md`, `examples/golden.md`, and `scripts/validate.sh`.
- Added negative check to ensure no `slash:` field is introduced unless separately verified.
- Added scope guardrail: no new command framework, CLI, dependency, mode syntax, or algorithm change.

## Work Objectives

### Core Objective
Make `/fast-reading` a first-class documented invocation phrase for the existing skill, following the caveman-style convention of placing slash usage in the skill description/body and user docs.

### Deliverables
- Updated `SKILL.md`
- Updated `README.md`
- Updated `examples/golden.md`
- Updated `scripts/validate.sh`
- Updated validation evidence under `.sisyphus/evidence/`

### Definition of Done (verifiable conditions with commands)
- `grep -n "/fast-reading" SKILL.md README.md examples/golden.md scripts/validate.sh`
- `grep -n "invokes /fast-reading" SKILL.md`
- `! grep -n "slash:" SKILL.md README.md`
- `bash scripts/validate.sh`

### Must Have
- `SKILL.md` description includes `invokes /fast-reading`.
- `SKILL.md` body shows `/fast-reading` as an activation/invocation phrase.
- `README.md` invocation section lists `/fast-reading`.
- `examples/golden.md` includes a small deterministic activation example with `/fast-reading` treated as user input, not transformed prose.
- `scripts/validate.sh` fails if slash coverage is removed from `SKILL.md`, `README.md`, or `examples/golden.md`.
- Existing natural-language triggers remain documented.

### Must NOT Have (guardrails, AI slop patterns, scope boundaries)
- Must not change the 40% bold-prefix algorithm.
- Must not add mode syntax such as `/fast-reading lite|full|ultra`.
- Must not add unverified `slash:` frontmatter.
- Must not add command framework, CLI transformer, package dependencies, browser extension, UI, or font files.
- Must not restructure the skill repo or rename existing files.

## Verification Strategy
> ZERO HUMAN INTERVENTION - all verification is agent-executed.
- Test decision: tests-after using existing dependency-free Bash validator plus targeted grep checks.
- QA policy: Every task has agent-executed scenarios.
- Evidence: `.sisyphus/evidence/task-{N}-{slug}.{ext}`

## Execution Strategy

### Parallel Execution Waves
Wave 1: Task 1 docs/examples slash coverage.
Wave 2: Task 2 validator update.
Wave 3: Task 3 validation/evidence/final consistency.

### Dependency Matrix (full, all tasks)
| Task | Depends On | Blocks |
|---|---|---|
| 1. Add `/fast-reading` docs/examples coverage | None | 2, 3 |
| 2. Update validator slash checks | 1 | 3 |
| 3. Run validation and final consistency checks | 1, 2 | Final verification |

### Agent Dispatch Summary (wave → task count → categories)
| Wave | Tasks | Categories |
|---|---:|---|
| 1 | 1 | writing |
| 2 | 1 | quick |
| 3 | 1 | quick |

## TODOs
> Implementation + Test = ONE task. Never separate.
> EVERY task MUST have: Agent Profile + Parallelization + QA Scenarios.

- [x] 1. Add slash invocation to skill docs and examples

  **What to do**: Update `SKILL.md`, `README.md`, and `examples/golden.md`. In `SKILL.md`, update the YAML description so it includes the exact phrase `invokes /fast-reading`, and add `/fast-reading` to body invocation examples or persistence text. In `README.md`, add `/fast-reading` to the invocation list and state it starts the same persistent mode as phrase triggers. In `examples/golden.md`, add a deterministic activation example showing `User: /fast-reading` and an expected assistant response or note that normal prose after activation is formatted; keep `/fast-reading` untransformed because it is user input/command text.
  **Must NOT do**: Do not add `slash:` frontmatter, new modes, new algorithm behavior, or runtime command code.

  **Recommended Agent Profile**:
  - Category: `writing` - Reason: bounded documentation/examples update.
  - Skills: [] - No skill needed.
  - Omitted: [`context7`] - External docs already researched.

  **Parallelization**: Can Parallel: NO | Wave 1 | Blocks: [2, 3] | Blocked By: []

  **References** (executor has NO interview context - be exhaustive):
  - Pattern: `/home/alma3lol/.agents/skills/caveman/SKILL.md` - Caveman convention: slash invocation appears in description/body text.
  - Current file: `SKILL.md` - Add slash trigger without altering formatting rules.
  - Current file: `README.md` - Add slash command to invocation docs.
  - Current file: `examples/golden.md` - Add deterministic activation example.

  **Acceptance Criteria** (agent-executable only):
  - [ ] `grep -n "invokes /fast-reading" SKILL.md`
  - [ ] `grep -n "/fast-reading" README.md`
  - [ ] `grep -n "/fast-reading" examples/golden.md`
  - [ ] `! grep -n "slash:" SKILL.md README.md`
  - [ ] `grep -q "40%" SKILL.md && grep -q "40%" README.md && grep -q "40%" examples/golden.md`

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Slash invocation is user-facing
    Tool: Bash
    Steps: Run `grep -n "/fast-reading" SKILL.md README.md examples/golden.md`
    Expected: Command exits 0 with matches in all three files.
    Evidence: .sisyphus/evidence/task-1-slash-docs.txt

  Scenario: No unverified slash metadata added
    Tool: Bash
    Steps: Run `! grep -n "slash:" SKILL.md README.md`
    Expected: Command exits 0; no `slash:` frontmatter or docs appear.
    Evidence: .sisyphus/evidence/task-1-no-slash-field.txt
  ```

  **Commit**: YES | Message: `docs(skill): add slash invocation docs` | Files: [`SKILL.md`, `README.md`, `examples/golden.md`]

- [x] 2. Update validator for slash invocation coverage

  **What to do**: Update `scripts/validate.sh` so it requires `/fast-reading` coverage. Add checks for `invokes /fast-reading` in `SKILL.md`, `/fast-reading` in `README.md`, and `/fast-reading` in `examples/golden.md`. Preserve all existing validator checks and dependency-free style.
  **Must NOT do**: Do not weaken or remove existing checks. Do not add dependencies or nonstandard tools.

  **Recommended Agent Profile**:
  - Category: `quick` - Reason: small Bash validation update.
  - Skills: [] - No skill needed.
  - Omitted: [`task-management`] - Current plan is enough.

  **Parallelization**: Can Parallel: NO | Wave 2 | Blocks: [3] | Blocked By: [1]

  **References** (executor has NO interview context - be exhaustive):
  - Current file: `scripts/validate.sh` - Existing `require_grep` style to extend.
  - Current file: `SKILL.md` - Must include exact `invokes /fast-reading`.
  - Current file: `README.md` and `examples/golden.md` - Must include `/fast-reading`.

  **Acceptance Criteria** (agent-executable only):
  - [ ] `grep -n "/fast-reading" scripts/validate.sh`
  - [ ] `grep -n "invokes /fast-reading" scripts/validate.sh`
  - [ ] `bash -n scripts/validate.sh`
  - [ ] `bash scripts/validate.sh`

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Validator enforces slash coverage
    Tool: Bash
    Steps: Run `grep -n "/fast-reading" scripts/validate.sh && grep -n "invokes /fast-reading" scripts/validate.sh`
    Expected: Command exits 0 with validator checks present.
    Evidence: .sisyphus/evidence/task-2-validator-slash-checks.txt

  Scenario: Validator still passes
    Tool: Bash
    Steps: Run `bash -n scripts/validate.sh && bash scripts/validate.sh`
    Expected: Syntax check exits 0 and validator prints PASS.
    Evidence: .sisyphus/evidence/task-2-validator-pass.txt
  ```

  **Commit**: YES | Message: `test(skill): validate slash invocation` | Files: [`scripts/validate.sh`]

- [x] 3. Run final validation and record slash evidence

  **What to do**: Run final validation and targeted slash checks. Capture output in `.sisyphus/evidence/task-3-slash-validation.txt`. Confirm no `slash:` metadata was added and no algorithm text changed from 40% rule.
  **Must NOT do**: Do not add new feature scope or change formatting behavior.

  **Recommended Agent Profile**:
  - Category: `quick` - Reason: validation/evidence capture only.
  - Skills: [] - No skill needed.
  - Omitted: [`review-work`] - Final verification wave handles review.

  **Parallelization**: Can Parallel: NO | Wave 3 | Blocks: [Final verification] | Blocked By: [1, 2]

  **References** (executor has NO interview context - be exhaustive):
  - Current file: `scripts/validate.sh` - Main validation command.
  - Current file: `.sisyphus/evidence/task-3-slash-validation.txt` - Required evidence path.

  **Acceptance Criteria** (agent-executable only):
  - [ ] `bash scripts/validate.sh`
  - [ ] `grep -n "/fast-reading" SKILL.md README.md examples/golden.md scripts/validate.sh`
  - [ ] `! grep -n "slash:" SKILL.md README.md`
  - [ ] `test -f .sisyphus/evidence/task-3-slash-validation.txt`
  - [ ] `grep -qi 'pass\|ok\|success' .sisyphus/evidence/task-3-slash-validation.txt`

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Slash update validation passes
    Tool: Bash
    Steps: Run `mkdir -p .sisyphus/evidence && bash scripts/validate.sh | tee .sisyphus/evidence/task-3-slash-validation.txt`
    Expected: Validator exits 0 and evidence contains PASS.
    Evidence: .sisyphus/evidence/task-3-slash-validation.txt

  Scenario: Slash coverage without unverified metadata
    Tool: Bash
    Steps: Run `grep -n "/fast-reading" SKILL.md README.md examples/golden.md scripts/validate.sh && ! grep -n "slash:" SKILL.md README.md`
    Expected: Slash trigger appears in required files; no `slash:` field exists.
    Evidence: .sisyphus/evidence/task-3-slash-coverage.txt
  ```

  **Commit**: YES | Message: `chore(skill): verify slash invocation` | Files: [`.sisyphus/evidence/task-3-slash-validation.txt`]

## Final Verification Wave (MANDATORY — after ALL implementation tasks)
> 4 review agents run in PARALLEL. ALL must APPROVE. Present consolidated results to user and get explicit "okay" before completing.
> **Do NOT auto-proceed after verification. Wait for user's explicit approval before marking work complete.**
> **Never mark F1-F4 as checked before getting user's okay.** Rejection or user feedback -> fix -> re-run -> present again -> wait for okay.
- [x] F1. Slash Invocation Compliance Audit — oracle
- [x] F2. Validator Quality Review — unspecified-high
- [x] F3. Manual Slash QA — unspecified-high
- [x] F4. Scope Fidelity Check — deep

## Commit Strategy
- Commit after each implementation task if the executor workflow supports it.
- Use the commit messages specified per task.
- Keep existing previous-plan commits intact.

## Success Criteria
- `/fast-reading` is documented as a supported invocation in skill docs.
- Existing natural-language triggers still work as documented.
- Existing fast-reading algorithm and copy-safety exclusions remain unchanged.
- `bash scripts/validate.sh` exits 0 and enforces slash coverage.
