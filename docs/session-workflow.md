# The Session Workflow

This is the heart of Study Vault: the disciplined flow of a single study session. Every session follows the same six phases.

## Phase 1 — You load the context

```
/study-vault:session <book> <passages>
```

The skill reads `meta.yaml`, loads the relevant `source/` files, and reviews the book's `_insights.md` to know what you've already explored.

## Phase 2 — You explain, first

Before the skill says anything substantive, it asks:

> "Before I say anything, tell me what you understood from these passages."

This ordering is deliberate. If the AI spoke first, you'd anchor on its framing. The point of Study Vault is that **your** interpretation is the primary output.

Your explanation can be:

- Written
- Dictated (the skill tolerates transcription errors)
- Rambling, unpolished, fragmentary
- In any language — though for a Spanish-translated book you'll likely want to explain in Spanish

Don't worry about organization or literary quality. Get your understanding out.

## Phase 3 — The skill responds with six moves

In order, with clear section headings:

### 3a. Reaffirmation and nuance

What did you get right? The skill quotes the source literally, by passage reference, to anchor your correct reading. Often it adds a subtle nuance you implied but didn't fully articulate.

### 3b. Corrections

What did you misread? The skill is direct but not harsh. Every correction is backed by a literal quote from the loaded source — not from the model's memory — so you can verify.

### 3c. Enrichment

Context, linguistic notes, connections to other passages in the same book that illuminate this one. If the word choice in a translation hides something in the original (common in Nietzsche, who wrote in German), the skill notes it.

### 3d. Connections with other authors

- **Default mode:** references only authors already in your vault. Cross-links to your own notes.
- **`--cross-references` mode:** includes authors from general knowledge, explicitly marked as *"external reference; verify independently."*

### 3e. Diagram

If the conceptual structure of the passage is diagrammable (hierarchy, cycle, progression, opposition), the skill generates a Mermaid diagram. Obsidian renders it natively. The skill generates **at most one** per session and skips it when the prose is linear.

### 3f. Socratic questions

1-3 questions designed to push you further. Good questions:

- Expose a tension you haven't resolved
- Ask you to apply the idea to your life or another case
- Force you to defend against a reasonable counter-argument

A good Socratic question feels slightly uncomfortable — it's supposed to.

## Phase 4 — You answer and synthesize

Respond to the questions. Don't feel obligated to answer all of them — if one sparks a longer thought, stay there.

End with a closing synthesis: *"So what I take away from this passage is..."* This is the line you will re-encounter in `study-vault:review` weeks later. Make it yours.

## Phase 5 — Save

The skill writes the entire session to `notes/YYYY-MM-DD-<unit-slug>.md`, using the session-note template. Every section you saw is persisted: your explanation, the six moves, the questions, your synthesis.

## Phase 6 — Update the thematic index

The skill proposes 2-5 themes the session touched (`superman`, `death-of-god`, `eternal-recurrence`, ...). You can accept, rename, or remove. Each theme gets a one-line entry in `_insights.md` with a link to today's note and a terse summary.

This is how your vault becomes searchable *by idea*. After ten sessions on Zarathustra and six on Creativity Inc., typing `/study-vault:review creativity` might surface the connection you made in week three between Nietzsche's self-overcoming and Pixar's braintrust — connections you'd forget otherwise.

## Modes and flags

- **`--cross-references`** — allow citing authors not in your vault, from general knowledge.
- **`continue`** as the passage argument — resolves to `progress.last_studied_unit + 1`.

## What the skill will not do

- Summarize the passage *for* you. The skill refuses to produce "here is what the passage means" as its first move, ever.
- Overwrite a note you've already saved. If a note for the same unit + same date exists, it rotates to `-2`, `-3`.
- Write outside the vault. The `.skill-root` check is checked before every write.
- Quote from memory. All quotes in phases 3a and 3b come from the loaded `source/` files. If the skill cannot locate a quote in the loaded text, it says so.

## Typical session length

10-30 minutes for a passage you read carefully. You can dictate your explanation in 2-3 minutes, receive the skill's response in 30 seconds, think for a few minutes, answer the Socratic questions in 5, and save. The output is a note of ~1000-2000 words that is 70% yours.

## Re-studying a passage

Read Prologue 1-5 today. A month from now, read it again and run the session again. The second session writes to a new note file (same unit, different date). Your two readings compared become a record of how your understanding evolved. This is what `study-vault:review` with `reinforce` mode surfaces.
