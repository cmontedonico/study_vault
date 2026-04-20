# Getting Started with Study Vault

This walks you through installing Study Vault and running your first study session in about 10 minutes.

## 1. Install prerequisites

- **Claude Code** — see https://claude.com/claude-code
- **Obsidian** (recommended) — https://obsidian.md. Not strictly required, but it renders diagrams, enables graph view, and is the intended reading experience.
- **pdftotext** — comes with `poppler`.
  - macOS: `brew install poppler`
  - Debian/Ubuntu: `sudo apt install poppler-utils`
  - Windows: install poppler or use the fallback of pasting text.

## 2. Clone and install skills

```bash
git clone git@github.com:cmontedonico/study_vault.git
cd study_vault
./install.sh
```

The installer registers Study Vault as a Claude Code plugin so you can invoke `/study-vault:ingest`, `/study-vault:session`, `/study-vault:review` from anywhere. You can re-run it after a `git pull` to pick up updates (a restart of Claude Code is required to reload plugin content).

## 3. Create your vault root

Pick the folder where your notes will live. If you already use Obsidian, a subfolder of your existing vault is ideal:

```bash
mkdir -p ~/Documents/vault/study-vault
touch ~/Documents/vault/study-vault/.skill-root
cp /path/to/study_vault/templates/README.md ~/Documents/vault/study-vault/README.md
cp /path/to/study_vault/templates/index.md ~/Documents/vault/study-vault/index.md
```

The `.skill-root` file is the safety marker — the skills will refuse to write anywhere that doesn't have one in its ancestry.

## 4. Ingest your first book

Pick a public-domain book. Project Gutenberg has thousands. For this walkthrough:

```
/study-vault:ingest https://www.gutenberg.org/cache/epub/1998/pg1998.txt
```

This is *Thus Spoke Zarathustra* (Thomas Common translation, public domain). The skill will:

1. Download the text.
2. Detect the title, author, language, and structure.
3. Ask you to confirm the structure before writing anything.
4. Write ~80 Markdown files into your vault under `authors/nietzsche-friedrich/thus-spoke-zarathustra/source/`.
5. Create an author context card and update the global index.

## 5. Run your first session

Read the Prologue, sections 1-5. Then:

```
/study-vault:session thus-spoke-zarathustra prologue 1-5
```

The skill will load those passages and ask: *"Before I say anything, tell me what you understood."*

Type or dictate your thoughts. Don't overthink it. When you're done, the skill will:

- Reaffirm what you got right, with literal quotes from Nietzsche's text.
- Correct anything you misread, with the correct reading and quote.
- Enrich with context, linguistic notes, connections.
- Maybe draw a Mermaid diagram of the conceptual structure.
- Ask you 1-3 Socratic questions.

Answer the questions, add your closing synthesis, and the skill saves the full dialogue as `notes/2026-04-19-prologue.md` in your vault. The theme index `_insights.md` is updated.

## 6. Review later

After you've studied a few passages, try:

```
/study-vault:review superman
```

This surfaces every note in your vault where the theme "superman" (or similar) appeared, with your own words, and offers to re-test you.

## 7. Open Obsidian

Point Obsidian at your vault. You'll see:

- A tree of authors → books → sources/notes.
- Rendered Mermaid diagrams in your notes.
- A graph view that connects notes by tags and `[[links]]`. After a few books, this view is your intellectual map.

---

That's the full loop. From here, read [architecture.md](architecture.md) to understand how the skills work internally, or [learning-method.md](learning-method.md) for the pedagogy behind the Socratic flow.
