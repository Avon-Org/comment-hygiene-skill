---
name: comment-hygiene
description: Curate source-code comments and docstrings by removing narration, boilerplate, and stale claims while preserving non-obvious intent, constraints, invariants, and gotchas. Use when cleaning comments or docstrings, reviewing a diff for comment quality, or checking whether comment cleanup removed important context. Never change executable code as part of the cleanup.
---

# Comment Hygiene

Curate comments and docstrings so each one earns its place. Remove information a
competent reader can recover from the code; preserve information the code cannot
express.

Never bulk-strip comments. Removing all comments can discard context that both
humans and coding agents need.

## Apply the test

For each comment or docstring, ask: **could a competent reader recover this by
reading the code itself?**

- If yes, remove it.
- If no, keep it and rewrite it as the shortest clear explanation of why.

## Remove noise

Remove:

- Narration that restates the next line.
- Docstrings that merely repeat a name, signature, parameters, return type, or
  field name.
- Commented-out code, decorative banners, and section dividers.
- Author stamps, dates, ticket IDs, phase labels, and process history. Preserve
  the underlying rationale when it still matters.
- Step-by-step travelogues, emoji decoration, and verbose mechanical summaries.

## Preserve signal

Preserve and tighten:

- Non-obvious intent or design rationale.
- External constraints, invariants, and surprising ordering requirements.
- Workaround reasons, unit or precision requirements, and operational gotchas.
- Public API documentation and documentation contracts relied on by users,
  generators, frameworks, or tooling.

```text
# Truncate to milliseconds; the datastore rejects microsecond precision.
# Snapshot is authoritative here; the live record may have drifted.
```

Do not force a genuinely complex explanation onto one line. Prefer the shortest
form that remains accurate and useful.

## Handle stale comments

Treat a comment that contradicts the code as a defect. Rewrite it to describe
the current rationale, or remove it when it has no remaining value. Never
preserve a claim known to be false.

If resolving the contradiction requires changing code, stop and report it as a
separate code issue.

## Protect behavior

Edit comments and docstrings only. Do not change executable tokens, formatting
outside the edited comment, imports, types, tests, or configuration.

Before changing a docstring, check whether runtime code, a framework, generated
documentation, tests, or tooling reads it. A docstring may be runtime data; keep
it when that cannot be ruled out.

After editing:

1. Inspect the diff and confirm every changed line belongs to a comment or
   docstring.
2. Run the narrowest language-appropriate syntax, build, or test check available.
3. For Python, compare before and after ASTs with docstring expression nodes
   ignored. Also run relevant tests when docstrings may be observed at runtime.
4. Revert any edit that crosses the comment-only boundary.

## Clean

When asked to clean:

1. Infer the scope from the request. If none is given, use the current branch
   diff; ask before expanding to an entire repository.
2. Read enough surrounding code to judge whether each comment is recoverable,
   stale, or load-bearing.
3. Apply the remove and preserve rules.
4. Run the behavior-protection checks.
5. Report comments removed, rewritten, and deliberately kept. Call out stale
   comments and any issue deferred because it requires a code change.

## Review

When asked to review, do not edit. Inspect the requested diff and report only
actionable findings with:

- File and line.
- Type: `slop`, `repeats-code`, `stale`, or `missing-why`.
- Why it matters.
- Recommended removal or replacement.

Review both directions: flag noise that should be removed and load-bearing
context that was deleted or is missing. Do not flag a concise, accurate comment
that carries non-obvious rationale.
