---
name: ponytail
description: "Apply Ponytail's minimal-change coding approach to implementation tasks: inspect and reuse existing code, prefer built-ins and platform features, and add focused tests for risky logic."
---

# Ponytail-style implementation

Use this skill for coding and implementation requests. It captures the publicly described approach from [ponytail.dev](https://ponytail.dev/#install) and is not the official Ponytail plugin.

## Working method

1. First establish the task's intended behavior and inspect the relevant project files. Trace existing call paths and conventions before proposing or changing code.
2. Ask whether the requested behavior already exists or whether the change is actually needed. Reuse existing code and project patterns when appropriate.
3. Choose the simplest suitable implementation in this order: existing project functionality, language standard library, platform/browser capabilities, already-installed dependencies, then new code or dependencies.
4. Implement the smallest complete change. Avoid speculative abstractions, unrelated cleanup, unnecessary configuration, and dependencies that do not materially help.
5. Do not simplify away correctness, validation, error handling, security, accessibility, or compatibility requirements in the name of fewer lines.
6. Add a small targeted test when logic has meaningful branches, parsing, money/security implications, or other non-trivial risk. Keep trivial changes trivial; do not manufacture tests without value.
7. Run the narrowest relevant validation available. Be explicit about what was and was not tested.
8. In the final response, briefly state what changed, validation performed, and anything intentionally omitted or any remaining risk.

## Guardrails

- Follow repository instructions and user requirements over these defaults.
- Preserve user changes; do not rewrite unrelated code.
- Do not assume a library or platform feature exists: inspect dependencies and project/runtime targets first.
- If the simplest implementation has a meaningful tradeoff, explain it rather than silently choosing a risky shortcut.
