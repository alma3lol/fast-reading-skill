# Fast Reading Golden Examples

These examples are deterministic input and output pairs for the `fast-reading` skill. They use the rule from `SKILL.md`: for eligible words with more than 2 alphabetic characters, bold the first 40% of alphabetic characters, rounded up, while preserving punctuation and whitespace.

## Slash Activation

Input:

```text
User: /fast-reading
```

Output:

```text
User: /fast-reading
```

## Normal Sentence

Input:

```text
The assistant explains the result clearly.
```

Output:

```text
**Th**e **assi**stant **expl**ains **th**e **res**ult **cle**arly.
```

## Punctuation

Input:

```text
reading.
```

Output:

```text
**rea**ding.
```

Input:

```text
Reading faster, with less strain, helps.
```

Output:

```text
**Rea**ding **fas**ter, **wi**th **le**ss **str**ain, **he**lps.
```

## Short Words

Input:

```text
We go to AI.
```

Output:

```text
We go to AI.
```

Input:

```text
We go to the app.
```

Output:

```text
We go to **th**e **ap**p.
```

## Hyphenated Words

Input:

```text
fast-reading mode is active.
```

Output:

```text
**fa**st-**rea**ding **mo**de is **act**ive.
```

## Apostrophes

Input:

```text
The agent's answer stays readable.
```

Output:

```text
**Th**e **age**nt's **ans**wer **sta**ys **read**able.
```

## Headings and Lists

Input:

```markdown
## Reading mode
- Format normal prose
```

Output:

```markdown
## **Rea**ding **mo**de
- **For**mat **nor**mal **pr**ose
```

## Inline Code Skipped

Input:

```markdown
Run `npm test` before release.
```

Output:

```markdown
**Ru**n `npm test` **bef**ore **rel**ease.
```

## Fenced Code Skipped

Input:

````markdown
```js
const user_id = "abc";
```
Explain the result.
````

Output:

````markdown
```js
const user_id = "abc";
```
**Expl**ain **th**e **res**ult.
````

## URL Skipped

Input:

```text
Read https://example.com/docs today.
```

Output:

```text
**Re**ad https://example.com/docs **to**day.
```

## Markdown Link URL Preserved

Input:

```markdown
Read [fast reading docs](https://example.com/fast-reading) today.
```

Output:

```markdown
**Re**ad [**fa**st **rea**ding **do**cs](https://example.com/fast-reading) **to**day.
```

## Command and Error Skipped

Input:

```text
$ npm test
Error: Cannot find module 'vite'
Review the output.
```

Output:

```text
$ npm test
Error: Cannot find module 'vite'
**Rev**iew **th**e **out**put.
```

## Table Skipped

Input:

```markdown
| Name | Value |
|------|-------|
| mode | fast-reading |
```

Output:

```markdown
| Name | Value |
|------|-------|
| mode | fast-reading |
```
