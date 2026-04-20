# The Learning Method

Study Vault is built on two old ideas. Understanding them helps you get more from the tool — and helps you decide whether it's the right tool for you.

## Socratic dialogue

Socrates did not teach by lecturing. He asked questions. His wager was that the student already has the knowledge; the teacher's job is to help the student find it and, importantly, to expose the contradictions the student is holding without knowing it.

Plato named this *maieutics* — from Greek *maieutikē*, "the art of midwifery." The teacher delivers the student's own thinking. The student does the labor.

Study Vault's `session` skill enforces this ordering: you speak first, always, before the AI. The AI then:

1. Reaffirms what you got right (so you can trust that part)
2. Corrects what you got wrong (so your map gets closer to the territory)
3. Enriches with context (so your map has more detail)
4. Asks questions (so you keep going)

The questions matter most. A good Socratic question is uncomfortable — it makes you notice that your position has a tension you hadn't noticed. That noticing is where learning happens.

## Active recall and written reflection

Hermann Ebbinghaus, a German psychologist working in the 1880s, ran experiments on himself for years and discovered what is now called the forgetting curve: most of what you read is gone in 24 hours, and almost all of it is gone in a week, unless you re-encounter it.

Modern cognitive science has added detail. Two effects dominate:

- **Active recall.** Retrieving information from memory strengthens the memory more than re-reading does. Explaining what you read, *from memory*, without looking at the book, is the single highest-leverage study technique.
- **Elaborative encoding.** Connecting new information to what you already know creates more retrieval paths. Writing about how Nietzsche's Superman relates to your own creative work is a stronger act of learning than re-reading the passage.

Study Vault's session workflow is designed for exactly these two effects. You close the book, open the skill, and explain. You then connect — to other books in your vault, to your own questions, to the author's broader project.

## Why this combination matters

Reading without active engagement is low-retention. Engagement without structure drifts into generalities. Structure without challenge becomes rote.

Socratic dialogue + active written recall combines all three: there's engagement (you write), structure (the six-phase flow), and challenge (the questions are designed to make you uncomfortable).

The AI's role is specific:

- It does not teach you. You teach yourself by writing.
- It checks you. It reaffirms correct readings with citations, so you can trust them. It corrects misreadings with citations, so you can verify them.
- It expands you. It connects your reading to things you know (your vault) and things you don't (public knowledge, gated behind a flag).
- It challenges you. It asks questions that probe the parts of your understanding that are still soft.

## What Study Vault is not

- **It is not a tutor that explains.** If you want "explain this passage to me," use a regular chatbot. Study Vault's session skill will refuse to do this as its first move.
- **It is not a summarizer.** If you want a one-paragraph summary of a book, plenty of tools do that. Study Vault's purpose is exactly to prevent you from outsourcing the thinking.
- **It is not a search engine.** The review skill can surface your past notes, but it is not designed to answer "what did Nietzsche say about the Superman?" as an encyclopedic query. It is designed to answer "what did *you* think when you read about the Superman?"

## How to get the most from it

1. **Write fast, then revise.** For your initial explanation (phase 2), dictate or speed-type. Don't polish. The skill is tolerant of mess.
2. **Answer the hardest Socratic question first.** The one you'd rather skip. That's where your understanding is softest.
3. **Re-study important passages.** A second session on the same unit two weeks later, with access to what you wrote the first time, is the highest-return study move you can make.
4. **Review weekly.** Use `study-vault:review` every week, even briefly. Notes go stale fast; active recall keeps them alive.
5. **Connect across books.** The `_insights.md` theme index is most valuable when it crosses book boundaries. When you notice a theme from one book showing up in another, add a link by hand.

## Reading list that influenced this design

- Plato, *Meno* and *Theaetetus* (for the Socratic method)
- Hermann Ebbinghaus, *Memory* (1885) (for the forgetting curve)
- Peter C. Brown et al., *Make It Stick* (for the evidence on active recall and spacing)

None of these are required reading to use Study Vault. But if you want to understand the "why," they are the roots.

**Note on related traditions:** Zettelkasten-style systems (e.g. Niklas Luhmann, Sönke Ahrens' *How to Take Smart Notes*) share the principle of "write to think, not to summarize." Study Vault borrows that principle but diverges in structure — its notes are per-session (one file per study sitting), not atomic (one file per idea), and it does not distinguish fleeting/literature/permanent notes. Study Vault is closer to a **Socratic tutor with memory** than a **Zettelkasten**. If you want atomic notes, build them yourself by hand in Obsidian alongside.
