# My Study Vault

This folder is managed by the [Study Vault](https://github.com/cmontedonico/study_vault) skills for Claude Code. It holds books I'm studying, my notes on them, and thematic insights that accumulate across my reading.

## Structure

- `.skill-root` — safety marker. Do not delete.
- `index.md` — dashboard of all books, progress, and recent sessions.
- `authors/` — one folder per author, with their books inside.

## Rules of the house

1. The three Study Vault skills are the only things that should write here programmatically. I can always edit notes by hand in Obsidian.
2. Content in `source/` folders is **immutable** — it's the book as ingested. Do not edit.
3. Content in `notes/` folders is **mine**. The skills append, but my hand-edits are welcome.
4. Thematic index `_insights.md` inside each book is maintained by the skills; it's safe to browse and add `[[links]]` but avoid restructuring.

## How to use

From Claude Code:

- `study-vault:ingest <PDF path or URL>` — add a new book
- `study-vault:session <book> <passages>` — study a passage
- `study-vault:review <topic>` — revisit what I've learned
