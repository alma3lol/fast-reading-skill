# Fast Reading Skill

## Purpose

`fast-reading` formats normal assistant prose with Markdown-bold word prefixes so responses are easier to skim. It imitates Bionic Reading and Fast Font style output using plain Markdown only.

The skill keeps meaning, tone, order, and technical accuracy unchanged. It only changes eligible prose formatting.

## Quick Start and Install

Install the skill by placing this directory where your AI agent loads skills, rules, commands, or reusable prompt instructions.

Common targets:

- User install: `~/.config/opencode/skills/fast-reading/`
- Project-local install: a project skill directory used by your OpenCode setup, such as `.opencode/skills/fast-reading/`
- Other AI agents: copy the contents of `SKILL.md` into the agent's custom instruction, system prompt, rule file, memory, or skill/plugin format.

The installed directory or prompt bundle should include `SKILL.md`. Keep this README and `examples/golden.md` with it if you want local documentation and deterministic examples.

## Compatibility with AI Agents

This skill is agent-agnostic. It does not require OpenCode-specific tools, MCP servers, runtime code, dependencies, or a browser extension. Any assistant can use it by reading `SKILL.md` and applying the formatting rules to normal prose responses.

Agent support levels:

- **Skill-aware agents**: install the directory in the agent's skill/plugin location.
- **Rule-file agents**: paste `SKILL.md` into the agent's rule file or instruction directory.
- **Prompt-only agents**: paste `SKILL.md` into the system prompt or custom instructions.
- **Agents without persistent state**: apply the formatting to the current response and ask the user to repeat the request when they want it again.

If an agent does not understand YAML frontmatter, slash commands, or persistent skill state, it can ignore the metadata and follow the plain-language instructions in `SKILL.md`.

## Invocation

Ask for any of these phrases to start the mode:

- `/fast-reading`
- `fast reading`
- `bionic reading`
- `fast font`
- `easier to skim`
- `reading mode`
- `fast-reading mode`

`/fast-reading` starts the same persistent mode as the phrase-based triggers when the host agent supports slash commands. In agents without slash command support, treat `/fast-reading` as plain text that requests fast-reading mode.

Once invoked, the mode persists across later assistant prose responses until stopped.

## Stop Behavior

Stop the mode with:

- `stop fast-reading`
- `normal mode`
- An equivalent stop request, such as asking to return to unformatted prose

After stopping, responses return to normal prose unless the user invokes fast-reading again.

## Formatting Rule

For each eligible word with more than 2 alphabetic characters:

1. Count only alphabetic characters.
2. Bold the first 40% of alphabetic characters, rounded up.
3. Bold at least 1 character.
4. Preserve punctuation and whitespace.

Examples:

- `reading.` becomes `**rea**ding.`
- `assistant` becomes `**assi**stant`
- `AI` stays `AI` because it has 2 alphabetic characters.

Hyphenated alphabetic segments are handled independently:

- `fast-reading` becomes `**fa**st-**rea**ding`

Apostrophe suffixes are preserved:

- `agent's` becomes `**age**nt's`

Markdown headings and list markers stay intact. The prose after those markers may transform.

Markdown links keep the URL target unchanged. The visible label may transform when doing so is safe and does not break the link.

## Examples

Input:

```text
Reading faster helps.
```

Output:

```text
**Rea**ding **fas**ter **he**lps.
```

Input:

```text
Use reading mode for simple prose.
```

Output:

```text
**Us**e **rea**ding **mo**de **fo**r **sim**ple **pr**ose.
```

See `examples/golden.md` for deterministic input and output pairs, including skip cases.

## Exclusions

Never transform copy-sensitive text, including:

- Fenced code blocks
- Inline code
- URLs
- Emails
- Shell commands
- Logs
- Exact error messages
- Markdown tables
- File paths
- Code identifiers
- API names
- Version tokens, such as `GPT-5`, `v2.0`, and `user_id`

If a response mixes normal prose with copy-sensitive content, transform only the eligible prose and leave excluded content unchanged.

## Files

- `SKILL.md`: Source of truth for activation, persistence, algorithm, exclusions, and boundaries.
- `README.md`: Overview, install notes, usage, and behavior summary.
- `examples/golden.md`: Deterministic examples for expected formatting and skipped content.

## Limitations and Scope Boundaries

This skill changes assistant response formatting only. It provides no browser extension, web UI, font file, font-rendering system, CLI transformer, dependency, or alternate algorithm.

The output is an opt-in reading aid. It does not guarantee faster reading, better comprehension, or visual accessibility for every reader.
