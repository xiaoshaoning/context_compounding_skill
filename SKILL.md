---
name: context-compounding
description: Store a non-obvious technical decision or a root-cause lesson in the shared personal store, and read the store before the next decision. Use after you make a non-obvious technical decision, or after you find the root cause of a problem. Do not use this skill for a simple query, a small change, or a fact that rg can find.
---

# Context Compounding

The personal store is `~/.agent-context/`. The store is one flat directory. It contains one file per entry. All agents share the same store. Each repository contains only a pointer file, `docs/CONTEXT.md`.

## Use this skill when

- You make a non-obvious technical decision.
- You find the root cause of a problem.

Do not use this skill for a simple query, a small change, or a fact that rg can find.

## Find an entry

    rg -n '^# ' ~/.agent-context/        # List all entries. The title is the one-line summary.
    rg -n -i <keyword> ~/.agent-context/ # Find an entry by keyword.

## Write an entry

Use the file name `YYYY-MM-DD-slug.md`. Write these four sections:

    # <one-line summary>

    Repo: <repository name>   # Use "all" when the entry applies to all repositories.

    - Decision/lesson: <one sentence>
    - Reason: <one sentence>
    - Obsolete when: <one sentence. Delete the entry when this condition occurs.>
    - Source: <file, command, or link>

Then append one line to `docs/CONTEXT.md` in the current repository:

    <one-line conclusion> — ~/.agent-context/<file>.md

## Check the result

Run the check after you write an entry. If the check fails, correct the format.

    bash check.sh

`SKIP` means that the store has no entries, or that the pointer file does not exist. This result is correct. `FAIL` means that an entry or a pointer has an error.
