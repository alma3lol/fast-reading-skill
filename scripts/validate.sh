#!/usr/bin/env bash
set -euo pipefail

require_file() {
  test -f "$1" || {
    printf 'FAIL: missing required file: %s\n' "$1" >&2
    exit 1
  }
}

require_grep() {
  pattern="$1"
  file="$2"
  label="$3"

  grep -Eq "$pattern" "$file" || {
    printf 'FAIL: missing %s in %s\n' "$label" "$file" >&2
    exit 1
  }
}

require_file 'SKILL.md'
require_file 'README.md'
require_file 'examples/golden.md'
require_file 'scripts/validate.sh'

require_grep '^name: fast-reading$' 'SKILL.md' 'frontmatter name: fast-reading'
require_grep 'Agent Compatibility|agent-agnostic' 'SKILL.md' 'agent compatibility instructions'
require_grep 'invokes /fast-reading' 'SKILL.md' 'slash invocation trigger'
require_grep 'Bionic Reading|bionic reading' 'SKILL.md' 'bionic reading trigger'
require_grep '40%' 'SKILL.md' '40% algorithm rule'
require_grep 'fenced code blocks' 'SKILL.md' 'fenced code block exclusion'
require_grep 'inline code' 'SKILL.md' 'inline code exclusion'
require_grep 'URLs' 'SKILL.md' 'URL exclusion'
require_grep 'stop fast-reading' 'SKILL.md' 'stop fast-reading phrase'
require_grep 'file paths' 'SKILL.md' 'file path exclusion'
require_grep 'API names' 'SKILL.md' 'API name exclusion'
require_grep 'version tokens' 'SKILL.md' 'version token exclusion'

require_grep 'Install|install' 'README.md' 'install instructions'
require_grep 'Compatibility with AI Agents|agent-agnostic' 'README.md' 'agent compatibility documentation'
require_grep 'Invocation|use|Ask for' 'README.md' 'invocation or use instructions'
require_grep '/fast-reading' 'README.md' 'slash invocation instructions'
require_grep 'stop fast-reading' 'README.md' 'stop fast-reading instructions'
require_grep 'normal mode' 'README.md' 'normal mode stop phrase'
require_grep '40%' 'README.md' '40% rule'
require_grep 'Exclusions|copy-sensitive' 'README.md' 'exclusions section'

require_grep '/fast-reading' 'examples/golden.md' 'slash invocation golden example'
require_grep '\*\*rea\*\*ding\.' 'examples/golden.md' 'reading punctuation golden output'
require_grep 'AI' 'examples/golden.md' 'short word AI coverage'
require_grep 'https://' 'examples/golden.md' 'URL coverage'
require_grep '`npm test`' 'examples/golden.md' 'inline code coverage'
require_grep '```js' 'examples/golden.md' 'fenced code coverage'
require_grep '^\| Name \| Value \|$' 'examples/golden.md' 'table coverage'
require_grep '\$ npm test' 'examples/golden.md' 'command coverage'
require_grep 'Error: Cannot find module' 'examples/golden.md' 'error coverage'
require_grep '\]\(https://example.com/fast-reading\)' 'examples/golden.md' 'Markdown link URL preservation coverage'

printf 'PASS: fast-reading skill validation passed\n'
