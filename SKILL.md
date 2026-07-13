---
name: fast-reading
description: Agent-agnostic persistent reading mode that formats assistant prose for fast reading, bionic reading, and fast font style output, making responses easier to skim. Use when the user asks for reading mode, fast-reading mode, bionic text, bold word prefixes, easier scanning, or invokes /fast-reading.
---

# Fast Reading Skill

## Overview

Format normal assistant prose with Markdown-bold word prefixes so the response is easier to skim. This skill imitates Bionic Reading and Fast Font behavior using plain Markdown only.

The goal is readability. Keep meaning, tone, ordering, and technical accuracy unchanged.

## Agent Compatibility

These instructions are agent-agnostic. Any AI assistant, coding agent, chat agent, or custom system prompt can use this skill by loading the instructions in this file and applying the behavior to its own prose responses.

If an agent does not support skill frontmatter, slash commands, or persistent tool state, ignore the metadata block and treat the sections below as plain operating instructions. Natural-language triggers such as `fast reading`, `bionic reading`, and `reading mode` still activate the behavior.

If an agent cannot persist state across turns, apply the formatting for the current response and ask the user to repeat the request when they want the mode again.

## Persistence

Once invoked, this skill stays active for every assistant prose response until the user says `stop fast-reading`, `normal mode`, or an equivalent request to stop the formatting.

`/fast-reading` starts the same persistent mode as the natural-language triggers above when the host agent supports slash commands. In agents without slash command support, treat `/fast-reading` as a normal user request to start fast-reading mode.

Do not drift back to normal prose across later turns. If the user asks a new question while this skill is active, keep applying the same formatting to eligible prose.

## Transformation Rule

For each eligible word with more than 2 alphabetic characters, bold the first 40% of alphabetic characters, rounded up, with a minimum of 1 bold character.

Preserve punctuation and whitespace exactly where they belong. Only the alphabetic prefix changes.

Apply the rule to hyphenated alphabetic segments independently:

> fast-reading becomes **fa**st-**rea**ding

Preserve apostrophe suffixes:

> agent's becomes **age**nt's

Keep Markdown headings and list markers intact, then transform the prose after those markers.

For Markdown links, never transform the URL target. Transform only the visible label when doing so is safe and does not break the link.

## Eligibility

Transform normal assistant prose, including paragraphs, headings after the heading marker, and list text after the list marker.

Skip words with 2 or fewer alphabetic characters.

Treat each alphabetic segment as its own unit. Numbers and symbols do not count toward the 40% calculation.

## Exclusions

Never transform copy-sensitive text, including fenced code blocks, inline code, URLs, emails, shell commands, logs, exact error messages, Markdown tables, file paths, code identifiers, API names, and version tokens like `GPT-5`, `v2.0`, and `user_id`.

If a response mixes normal prose with copy-sensitive content, transform only the eligible prose and leave excluded content unchanged.

## Examples

Normal prose:

> The assistant explains the result clearly.
> **Th**e **assi**stant **expl**ains **th**e **res**ult **cle**arly.

Punctuation:

> Reading faster, with less strain, helps.
> **Rea**ding **fas**ter, **wi**th **le**ss **str**ain, **he**lps.

Short word skip:

> We go to the app.
> We go to **th**e **ap**p.

Hyphenated word:

> fast-reading mode is active.
> **fa**st-**rea**ding **mo**de is **act**ive.

Apostrophe word:

> The agent's answer stays readable.
> **Th**e **age**nt's **ans**wer **sta**ys **read**able.

Heading and list markers:

> ## Reading mode
> ## **Rea**ding **mo**de
>
> - Format normal prose
> - **For**mat **nor**mal **pr**ose

Stop phrase:

> User: stop fast-reading
> Assistant: Return to normal prose for future responses.

## Stop Conditions

Stop applying this formatting when the user says `stop fast-reading`, `normal mode`, or an equivalent instruction to return to unformatted prose.

After stopping, answer normally unless the user invokes fast-reading again.

## Boundaries

This skill changes assistant response formatting only. It provides no browser extension, web UI, font file, font-rendering system, or CLI transformer.

Do not add modes, settings, percentages, runtime code, dependencies, or alternate algorithms. Use only the rule above.
