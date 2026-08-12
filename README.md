# Comment Hygiene

**Cut the slop. Keep the signal.**

Comment Hygiene is a small agent skill for curating source-code comments and
docstrings. It removes narration a reader can recover from the code while
preserving the intent, constraints, invariants, workarounds, and gotchas that
the code cannot explain by itself.

It works with Claude Code and Codex and supports two workflows:

- `clean`: edit comments and docstrings without changing executable code.
- `review`: flag comment-quality problems without editing.

## Why curate instead of strip?

Comments serve two readers with different needs. Redundant or stale comments
slow humans down, but useful natural-language context helps coding agents
understand a system. In Avon AI's experiment, stripping comments reduced agent
comprehension by roughly 30%, while a curated version matched the original.

The rule is simple:

> Could a competent reader recover this from the code itself?

- If yes, remove it.
- If no, keep the shortest clear explanation of *why*.

```python
# Bad: increment the retry count
retry_count += 1

# Good: the provider rate-limits in bursts, so retries need backoff
await retry_with_backoff()
```

The skill also catches stale comments, which are worse than missing comments
because they confidently describe behavior the code no longer has.

## Install

Clone the repository, then run the installer:

```sh
git clone https://github.com/Avon-Org/comment-hygiene-skill.git
cd comment-hygiene-skill
./install.sh all
```

Install for only one agent:

```sh
./install.sh claude
./install.sh codex
```

The script installs the skill to the standard personal skill directory:

| Agent | Location |
| --- | --- |
| Claude Code | `~/.claude/skills/comment-hygiene` |
| Codex | `~/.agents/skills/comment-hygiene` |

Run the installer again to update an existing installation. If a newly created
top-level skill directory is not detected in the current session, restart the
agent.

See the official skill documentation for
[Claude Code](https://code.claude.com/docs/en/skills) and
[Codex](https://developers.openai.com/codex/skills).

## Use

In Claude Code:

```text
/comment-hygiene clean the comments in src/payments
/comment-hygiene review this branch's diff
```

In Codex:

```text
$comment-hygiene Clean the comments in src/payments.
$comment-hygiene Review this branch's diff without editing.
```

You can also ask naturally, for example: "Curate the comments in this diff;
remove narration, preserve the non-obvious why, and do not change code."

## What it removes

- Comments that narrate the next line.
- Boilerplate docstrings that repeat names, signatures, or types.
- Commented-out code and decorative section banners.
- Author, date, ticket, phase, and process-history noise.
- Stale comments that contradict current behavior.

## What it preserves

- Non-obvious intent and design rationale.
- Constraints imposed by external systems.
- Invariants and surprising ordering requirements.
- Workaround reasons, precision requirements, and operational gotchas.
- Documentation contracts that tools or users rely on.

The safety boundary is strict: comment cleanup must not become a disguised code
change. The skill inspects the diff and runs language-appropriate checks before
reporting completion. Because docstrings can be runtime data, it preserves them
when frameworks, tooling, or application code may inspect them.

## License

[MIT](LICENSE) © 2026 Avon AI
