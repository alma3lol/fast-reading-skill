# Learnings

## 2026-07-13 Task: start-work
- Repository is greenfield except `.git/` and `.sisyphus/` state.
- Plan source of truth: `.sisyphus/plans/fast-reading-skill.md`.
- Existing local skill examples already identified in plan: `/home/alma3lol/.agents/skills/caveman/SKILL.md` and `/home/alma3lol/.config/opencode/skills/context7/SKILL.md`.

## 2026-07-13 Task: context-research
- Local skill conventions: `SKILL.md` uses YAML frontmatter with at least `name` and `description`; richer skills may include metadata but runtime primarily relies on name/description.
- `caveman` is the strongest local template for persistent response formatting, stop phrases, clarity exceptions, and boundaries.
- `context7/README.md` is the closest local README shape: purpose, quick start, workflow, file list, extension guidance.
- Official OpenCode docs: skills live in one folder per skill name with `SKILL.md`; searched locations include `.opencode/skills/<name>/SKILL.md`, `~/.config/opencode/skills/<name>/SKILL.md`, `.claude/skills/<name>/SKILL.md`, and `.agents/skills/<name>/SKILL.md` variants.
- Skill names should be lowercase alphanumeric with single hyphen separators; `fast-reading` matches this.
- Official docs list optional frontmatter fields like `license`, `compatibility`, and `metadata`, but runtime code found by librarian may only decode `name`, `description`, and `slash`; do not rely on optional fields for behavior.
- Good response-style skill examples frontload trigger phrases in the description and include hard style rules, examples, stop phrases, and boundaries.

## 2026-07-13 Task: README and golden examples
- Created `README.md` and `examples/golden.md` from `SKILL.md` as the source of truth.
- Golden examples include deterministic transform cases plus skipped copy-sensitive content: inline code, fenced code, URLs, link targets, commands, errors, and tables.
- Markdown LSP diagnostics could not run because no `.md` LSP server is configured in this workspace.

## 2026-07-13 Task: validation script
- Created dependency-free `scripts/validate.sh` using Bash plus `test` and `grep`; it verifies required docs, frontmatter, algorithm terms, exclusions, README usage/stop/install coverage, and golden skip examples.
- Bash LSP diagnostics were unavailable because `bash-language-server` is not installed; `bash -n scripts/validate.sh` and `bash scripts/validate.sh` passed instead.

## 2026-07-13 Task: final consistency polish
- Added the exact phrase `no browser extension` to both `SKILL.md` and `README.md` while preserving the formatting-only scope boundary.
- Task 5 evidence files record PASS lines for fast-reading stop wording and copy-safety exclusion checks.

## 2026-07-13 Task: final verification wave
- F1 Plan Compliance Audit verdict: APPROVE.
- F2 Code Quality Review verdict: APPROVE.
- F3 Real Manual QA verdict: APPROVE.
- F4 Scope Fidelity Check verdict: APPROVE.
- Final validator output remained `PASS: fast-reading skill validation passed`.

## 2026-07-13 Task: slash invocation docs
- Documented slash invocation by adding `invokes /fast-reading` to the skill description and body/README text, matching the caveman convention without adding `slash:` frontmatter.

## Task 3 slash validation - 2026-07-13
- Final validation passed via `bash scripts/validate.sh`; evidence saved to `.sisyphus/evidence/task-3-slash-validation.txt`.
- Slash invocation coverage, no `slash:` metadata, and 40% algorithm checks passed; evidence saved to `.sisyphus/evidence/task-3-slash-coverage.txt`.
