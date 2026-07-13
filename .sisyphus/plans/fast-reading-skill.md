# Fast Reading Skill

## TL;DR
> **Summary**: Create a greenfield opencode-style skill that forces assistant prose into a Bionic Reading / Fast Font-like Markdown-bold prefix format while preserving copy-sensitive content.
> **Deliverables**:
> - `SKILL.md` with YAML frontmatter and persistent fast-reading response rules
> - `README.md` with install/use instructions
> - `examples/golden.md` with deterministic transformation and skip examples
> - `scripts/validate.sh` with dependency-free structural/golden validation
> **Effort**: Short
> **Parallel**: YES - 2 waves
> **Critical Path**: Task 1 → Task 2 → Task 4 → Task 5

## Context

### Original Request
User wants an AI skill that creates a Bionic Reading-like feature where text is faster to read. A font called Fast Font exists, but the desired deliverable is a skill that forces AI agents to return text in that format.

### Interview Summary
- Output format: Markdown bold prefixes.
- Activation: all assistant prose.
- Validation: include minimal tests/golden examples.
- Repository is greenfield and currently has no tracked files, README, skill metadata, examples, tests, or CI.

### Metis Review (gaps addressed)
- Added exact skill name default: `fast-reading`.
- Added activation trigger language to skill metadata.
- Added strict copy-safety guardrails for code, URLs, logs, commands, paths, tables, identifiers, emails, and exact quoted output.
- Avoided scope creep: no browser extension, font files, CLI package, external dependencies, or configurable algorithms.
- Added executable validation requirements using shell checks and golden examples.

## Work Objectives

### Core Objective
Create a portable text-formatting skill whose `SKILL.md` instructs AI agents to persistently format normal prose by bolding the leading portion of eligible words, making responses easier to skim/read while preserving technical copyability.

### Deliverables
- `SKILL.md`
- `README.md`
- `examples/golden.md`
- `scripts/validate.sh`

### Definition of Done (verifiable conditions with commands)
- `test -f SKILL.md`
- `test -f README.md`
- `test -f examples/golden.md`
- `test -x scripts/validate.sh`
- `bash scripts/validate.sh`

### Must Have
- YAML frontmatter in `SKILL.md` with `name: fast-reading` and a description containing trigger phrases: `fast reading`, `bionic reading`, `fast font`, `easier to skim`, `reading mode`.
- Persistent behavior section: active for every assistant prose response after invocation unless user says `stop fast-reading`, `normal mode`, or equivalent.
- Transformation rule: for each eligible word with more than 2 alphabetic characters, bold the first 40% of alphabetic characters, rounded up, minimum 1 bold character; preserve punctuation and whitespace.
- Hyphenated words: transform each alphabetic segment separately, e.g. `fast-reading` → `**fa**st-**rea**ding`.
- Apostrophe words: treat the alphabetic base as one word and preserve apostrophe suffix, e.g. `agent's` → `**age**nt's`.
- Markdown headings/lists: preserve structure markers and transform prose after markers.
- Markdown links: transform visible label only if safe, never transform URL target.

### Must NOT Have (guardrails, AI slop patterns, scope boundaries)
- Must not create a browser extension, web UI, font file, or font-rendering system.
- Must not add npm/pnpm/yarn/python package dependencies.
- Must not transform fenced code blocks, inline code, URLs, emails, shell commands, logs, exact error messages, Markdown tables, file paths, code identifiers, API names, or version tokens like `GPT-5`, `v2.0`, `user_id`.
- Must not double-bold already-bold Markdown.
- Must not include vague instructions like “make it look bionic” without exact rules.

## Verification Strategy
> ZERO HUMAN INTERVENTION - all verification is agent-executed.
- Test decision: tests-after using a dependency-free Bash validation script.
- QA policy: Every task has agent-executed scenarios.
- Evidence: `.sisyphus/evidence/task-{N}-{slug}.{ext}`

## Execution Strategy

### Parallel Execution Waves
> Target: 5-8 tasks per wave. This small greenfield skill needs fewer tasks; over-splitting would add noise.

Wave 1: Task 1 skill specification, Task 2 docs/examples, Task 3 validation script.
Wave 2: Task 4 validation pass, Task 5 polish/consistency.

### Dependency Matrix (full, all tasks)
| Task | Depends On | Blocks |
|---|---|---|
| 1. Create `SKILL.md` | None | 4, 5 |
| 2. Create README and golden examples | None | 4, 5 |
| 3. Create validation script | 1, 2 | 4 |
| 4. Run validation and fix plan-specified gaps | 1, 2, 3 | 5 |
| 5. Final repo consistency pass | 4 | Final verification |

### Agent Dispatch Summary (wave → task count → categories)
| Wave | Tasks | Categories |
|---|---:|---|
| 1 | 3 | writing, quick, quick |
| 2 | 2 | quick, writing |

## TODOs
> Implementation + Test = ONE task. Never separate.
> EVERY task MUST have: Agent Profile + Parallelization + QA Scenarios.

- [x] 1. Create the fast-reading skill instruction file

  **What to do**: Create `SKILL.md` at repo root. Use YAML frontmatter with `name: fast-reading` and a trigger-rich description. Add sections: Overview, Persistence, Transformation Rule, Eligibility, Exclusions, Examples, Stop Conditions, Boundaries. Model persistence/exclusion clarity after `/home/alma3lol/.agents/skills/caveman/SKILL.md:13-21` and `/home/alma3lol/.agents/skills/caveman/SKILL.md:54-67`. Specify Markdown-bold prefix transformation exactly: words with >2 alphabetic characters get first 40% of alphabetic characters bolded, rounded up, minimum 1; preserve punctuation/whitespace; transform hyphenated alphabetic segments independently; preserve apostrophe suffixes.
  **Must NOT do**: Do not add runtime code, dependencies, font files, browser extension content, or vague visual-only instructions. Do not instruct agents to transform copy-sensitive content.

  **Recommended Agent Profile**:
  - Category: `writing` - Reason: primary work is precise skill-instruction authoring.
  - Skills: [] - No external skill needed.
  - Omitted: [`context7`] - No library documentation needed.

  **Parallelization**: Can Parallel: YES | Wave 1 | Blocks: [3, 4, 5] | Blocked By: []

  **References** (executor has NO interview context - be exhaustive):
  - Pattern: `/home/alma3lol/.agents/skills/caveman/SKILL.md:1-9` - YAML frontmatter format.
  - Pattern: `/home/alma3lol/.agents/skills/caveman/SKILL.md:13-21` - Persistent response-style rule and exclusions.
  - Pattern: `/home/alma3lol/.agents/skills/caveman/SKILL.md:54-67` - Clarity exceptions and boundaries.
  - Pattern: `/home/alma3lol/.config/opencode/skills/context7/SKILL.md:1-4` - Simple `name` and `description` frontmatter.

  **Acceptance Criteria** (agent-executable only):
  - [ ] `test -f SKILL.md`
  - [ ] `grep -q '^name: fast-reading$' SKILL.md`
  - [ ] `grep -qi 'bionic reading' SKILL.md`
  - [ ] `grep -q '40%' SKILL.md`
  - [ ] `grep -qi 'fenced code blocks' SKILL.md`
  - [ ] `grep -qi 'inline code' SKILL.md`
  - [ ] `grep -qi 'URLs' SKILL.md`
  - [ ] `grep -qi 'stop fast-reading' SKILL.md`

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Skill metadata and rule exist
    Tool: Bash
    Steps: Run `test -f SKILL.md && grep -q '^name: fast-reading$' SKILL.md && grep -q '40%' SKILL.md`
    Expected: Command exits 0.
    Evidence: .sisyphus/evidence/task-1-skill-metadata.txt

  Scenario: Copy-sensitive exclusions documented
    Tool: Bash
    Steps: Run `grep -Eiq 'fenced code blocks|inline code|URLs|commands|logs|tables|file paths|API names' SKILL.md`
    Expected: Command exits 0 and matching exclusion text is present.
    Evidence: .sisyphus/evidence/task-1-exclusions.txt
  ```

  **Commit**: YES | Message: `feat(skill): add fast-reading instructions` | Files: [`SKILL.md`]

- [x] 2. Create README and deterministic golden examples

  **What to do**: Create `README.md` and `examples/golden.md`. README must explain purpose, install target options (`~/.config/opencode/skills/fast-reading/` or project skill directory if used by the executor's opencode setup), invocation phrases, stop phrases, algorithm, and exclusions. `examples/golden.md` must contain exact input/output pairs for normal prose, punctuation, short words, hyphenated words, apostrophes, headings/lists, inline code skipped, fenced code skipped, URL skipped, Markdown link URL preserved, command/error skipped, and table skipped.
  **Must NOT do**: Do not include examples that require visual judgment. Do not describe unsupported browser/font behavior as included.

  **Recommended Agent Profile**:
  - Category: `writing` - Reason: docs and examples need clarity and deterministic wording.
  - Skills: [] - No external skill needed.
  - Omitted: [`frontend-ui-ux`] - No UI work.

  **Parallelization**: Can Parallel: YES | Wave 1 | Blocks: [3, 4, 5] | Blocked By: []

  **References** (executor has NO interview context - be exhaustive):
  - Pattern: `/home/alma3lol/.config/opencode/skills/context7/README.md` - Skill README overview, quick start, files list.
  - Pattern: `/home/alma3lol/.agents/skills/caveman/SKILL.md:39-52` - Compact before/after examples for response-style behavior.

  **Acceptance Criteria** (agent-executable only):
  - [ ] `test -f README.md`
  - [ ] `test -f examples/golden.md`
  - [ ] `grep -qi 'install' README.md`
  - [ ] `grep -qi 'stop fast-reading' README.md`
  - [ ] `grep -Fq '**rea**ding.' examples/golden.md`
  - [ ] `grep -q 'AI' examples/golden.md`
  - [ ] `grep -q 'https://' examples/golden.md`

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Documentation covers use and stop behavior
    Tool: Bash
    Steps: Run `grep -Eiq 'install|invoke|stop fast-reading|normal mode' README.md`
    Expected: Command exits 0.
    Evidence: .sisyphus/evidence/task-2-readme-coverage.txt

  Scenario: Golden examples cover transform and skip cases
    Tool: Bash
    Steps: Run `grep -Fq '**rea**ding.' examples/golden.md && grep -q 'inline code' examples/golden.md && grep -q 'fenced code' examples/golden.md && grep -q 'https://' examples/golden.md`
    Expected: Command exits 0.
    Evidence: .sisyphus/evidence/task-2-golden-coverage.txt
  ```

  **Commit**: YES | Message: `docs(skill): document fast-reading usage` | Files: [`README.md`, `examples/golden.md`]

- [x] 3. Add dependency-free validation script

  **What to do**: Create `scripts/validate.sh` as an executable POSIX/Bash script. It must fail fast (`set -euo pipefail`) and check required files, frontmatter fields, required trigger phrases, algorithm terms, exclusion terms, README install/stop instructions, and golden example coverage. Keep it dependency-free: use shell built-ins plus standard `grep`/`test` only. The script must print a final line containing `PASS`, `OK`, or `SUCCESS` on successful completion.
  **Must NOT do**: Do not introduce package managers, test frameworks, CI files, or external dependencies.

  **Recommended Agent Profile**:
  - Category: `quick` - Reason: small validation script with simple shell checks.
  - Skills: [] - No extra skill needed.
  - Omitted: [`task-management`] - Plan already supplies task tracking.

  **Parallelization**: Can Parallel: NO | Wave 1 | Blocks: [4, 5] | Blocked By: [1, 2]

  **References** (executor has NO interview context - be exhaustive):
  - Pattern: `SKILL.md` - Validate exact content produced by Task 1.
  - Pattern: `README.md` and `examples/golden.md` - Validate exact content produced by Task 2.

  **Acceptance Criteria** (agent-executable only):
  - [ ] `test -f scripts/validate.sh`
  - [ ] `test -x scripts/validate.sh`
  - [ ] `grep -q 'set -euo pipefail' scripts/validate.sh`
  - [ ] `grep -Eiq 'PASS|OK|SUCCESS' scripts/validate.sh`
  - [ ] `bash scripts/validate.sh`

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Validation passes on completed skill repo
    Tool: Bash
    Steps: Run `bash scripts/validate.sh`
    Expected: Command exits 0.
    Evidence: .sisyphus/evidence/task-3-validation-pass.txt

  Scenario: Validator checks required skill metadata
    Tool: Bash
    Steps: Run `grep -q 'SKILL.md' scripts/validate.sh && grep -q 'name: fast-reading' scripts/validate.sh`
    Expected: Command exits 0.
    Evidence: .sisyphus/evidence/task-3-validator-metadata.txt
  ```

  **Commit**: YES | Message: `test(skill): add validation script` | Files: [`scripts/validate.sh`]

- [x] 4. Execute validation and fix plan-specified gaps

  **What to do**: Run `bash scripts/validate.sh`. If it fails, fix only the files created by Tasks 1-3 to satisfy this plan. Capture the final successful output in `.sisyphus/evidence/task-4-validation.txt`.
  **Must NOT do**: Do not add new dependencies, new task scope, or unrelated files. Do not weaken validation to make failures pass.

  **Recommended Agent Profile**:
  - Category: `quick` - Reason: validation/fix loop should be small and bounded.
  - Skills: [] - No extra skill needed.
  - Omitted: [`review-work`] - Final verification wave handles review.

  **Parallelization**: Can Parallel: NO | Wave 2 | Blocks: [5] | Blocked By: [1, 2, 3]

  **References** (executor has NO interview context - be exhaustive):
  - Pattern: `scripts/validate.sh` - Must remain strict and dependency-free.
  - Pattern: `.sisyphus/evidence/task-4-validation.txt` - Required evidence output path.

  **Acceptance Criteria** (agent-executable only):
  - [ ] `bash scripts/validate.sh`
  - [ ] `test -f .sisyphus/evidence/task-4-validation.txt`
  - [ ] `grep -qi 'pass\|ok\|success' .sisyphus/evidence/task-4-validation.txt`

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Full validation success captured
    Tool: Bash
    Steps: Run `mkdir -p .sisyphus/evidence && bash scripts/validate.sh | tee .sisyphus/evidence/task-4-validation.txt`
    Expected: Validator exits 0 and evidence file exists.
    Evidence: .sisyphus/evidence/task-4-validation.txt

  Scenario: Validation script was not weakened
    Tool: Bash
    Steps: Run `grep -Eiq 'SKILL.md|README.md|examples/golden.md|40%|URLs|inline code' scripts/validate.sh`
    Expected: Command exits 0.
    Evidence: .sisyphus/evidence/task-4-validator-strictness.txt
  ```

  **Commit**: YES | Message: `chore(skill): verify fast-reading skill` | Files: [`SKILL.md`, `README.md`, `examples/golden.md`, `scripts/validate.sh`, `.sisyphus/evidence/task-4-validation.txt`]

- [x] 5. Final consistency and copy-safety polish

  **What to do**: Review `SKILL.md`, `README.md`, and `examples/golden.md` for consistency. Ensure the same algorithm, stop phrases, exclusions, and scope boundaries appear in all relevant files. Ensure generated examples do not corrupt code blocks, inline code, URLs, emails, commands, errors, tables, file paths, API names, or version tokens. Run `bash scripts/validate.sh` again after any edits.
  **Must NOT do**: Do not expand into configuration options, additional algorithms, CLI transformer, CI, or browser/font features.

  **Recommended Agent Profile**:
  - Category: `writing` - Reason: consistency/polish across instruction docs.
  - Skills: [] - No extra skill needed.
  - Omitted: [`ai-slop-remover`] - Single-purpose docs are small enough for direct polish.

  **Parallelization**: Can Parallel: NO | Wave 2 | Blocks: [Final verification] | Blocked By: [4]

  **References** (executor has NO interview context - be exhaustive):
  - Pattern: `SKILL.md` - Source of truth for behavior.
  - Pattern: `README.md` - User-facing install/use docs.
  - Pattern: `examples/golden.md` - Deterministic expected outputs.
  - Pattern: `scripts/validate.sh` - Executable quality gate.

  **Acceptance Criteria** (agent-executable only):
  - [ ] `bash scripts/validate.sh`
  - [ ] `grep -qi 'no browser extension' README.md SKILL.md`
  - [ ] `grep -Eiq 'code identifiers|API names|file paths|version tokens' SKILL.md`
  - [ ] `grep -q 'fast-reading' README.md SKILL.md`

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Consistent naming and stop phrase
    Tool: Bash
    Steps: Run `grep -q 'fast-reading' SKILL.md README.md && grep -qi 'stop fast-reading' SKILL.md README.md`
    Expected: Command exits 0.
    Evidence: .sisyphus/evidence/task-5-consistency.txt

  Scenario: Copy-safety exclusions remain explicit
    Tool: Bash
    Steps: Run `grep -Eiq 'file paths|API names|version tokens|inline code|fenced code blocks|URLs|tables' SKILL.md`
    Expected: Command exits 0.
    Evidence: .sisyphus/evidence/task-5-copy-safety.txt
  ```

  **Commit**: YES | Message: `docs(skill): polish fast-reading guidance` | Files: [`SKILL.md`, `README.md`, `examples/golden.md`, `scripts/validate.sh`]

## Final Verification Wave (MANDATORY — after ALL implementation tasks)
> 4 review agents run in PARALLEL. ALL must APPROVE. Present consolidated results to user and get explicit "okay" before completing.
> **Do NOT auto-proceed after verification. Wait for user's explicit approval before marking work complete.**
> **Never mark F1-F4 as checked before getting user's okay.** Rejection or user feedback -> fix -> re-run -> present again -> wait for okay.
- [x] F1. Plan Compliance Audit — oracle
- [x] F2. Code Quality Review — unspecified-high
- [x] F3. Real Manual QA — unspecified-high
- [x] F4. Scope Fidelity Check — deep

## Commit Strategy
- Commit after each implementation task if the executor workflow supports it.
- Use the commit messages specified per task.
- Do not commit `.sisyphus/drafts/`.

## Success Criteria
- Skill repo contains `SKILL.md`, `README.md`, `examples/golden.md`, and executable `scripts/validate.sh`.
- `bash scripts/validate.sh` exits 0.
- Skill instructions force Markdown-bold prefix formatting for all prose after activation.
- Copy-sensitive content remains unmodified by instruction.
- Golden examples cover both transformation and non-transformation cases.
