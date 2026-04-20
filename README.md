# Study Vault

**An AI-assisted Socratic study companion for books, built on Claude Code skills and Obsidian.**

Study Vault turns reading into active learning. You read a chapter, explain what you understood in your own words, and an AI tutor reaffirms what you got right, corrects mistakes with citations from the source text, enriches with related ideas, and asks Socratic questions that push you deeper. Every session is persisted as Markdown in your Obsidian vault so you can revisit, search, and build on your learning over months and years.

## Why

Most reading apps summarize books *for* you. Study Vault does the opposite — it forces *you* to do the writing, then makes that writing sharper. The learning happens in your head, not in the model. The AI is a tutor, not a replacement.

The method combines two ideas:

- **Socratic dialogue (Plato, ~400 BCE):** real understanding comes from articulating, questioning, and refining your own thinking — not from receiving information.
- **Spaced, written reflection (Ebbinghaus onwards):** knowledge consolidates when you re-encounter it and connect it to what you already know.

## How it works

1. **Ingest a book** — point `study-vault:ingest` at a PDF, URL, or pasted text. The skill partitions the book into chapters/passages and stores them as Markdown in your vault.
2. **Study a passage** — invoke `study-vault:session`, explain what you understood. The AI reaffirms, corrects, enriches with cross-references, optionally draws a Mermaid diagram, and asks 1–3 Socratic questions. Your answers and the full dialogue are saved as a note.
3. **Review later** — `study-vault:review` lets you search your notes by topic, book, or author, and optionally re-tests you on old material.

All content lives in plain Markdown inside a subfolder of your Obsidian vault. Nothing is locked in. If you stop using Study Vault tomorrow, you keep everything.

## Installation

### Prerequisites

- [Claude Code](https://claude.com/claude-code) installed and authenticated
- [Obsidian](https://obsidian.md) (optional but recommended — renders diagrams, enables graph view and backlinks)
- `pdftotext` command available (ships with `poppler`: `brew install poppler` on macOS, `apt install poppler-utils` on Debian/Ubuntu)
- A pre-existing Obsidian vault, or any folder where you want to keep your study notes

### Quick install

```bash
git clone git@github.com:cmontedonico/study_vault.git
cd study_vault
./install.sh
```

The installer registers the `study-vault` plugin so its three skills are available inside Claude Code. After it finishes, restart Claude Code and you can invoke:

- `/study-vault:ingest`
- `/study-vault:session`
- `/study-vault:review`

### Bootstrap your vault

The first time you run any skill, it will ask where your vault is. Point it at a folder (e.g. `~/Documents/vault/study-vault`). The skill will create a `.skill-root` marker and a minimal structure. From then on, the skills will only read/write inside that folder.

## Your first study session (5 minutes)

```
You: /study-vault:ingest https://www.gutenberg.org/cache/epub/1998/pg1998.txt
Claude: [parses the book, detects Thus Spoke Zarathustra / Nietzsche, creates source MD files, confirms]

You: /study-vault:session zarathustra prologue 1-5
Claude: What did you understand from these passages?

You: [you explain in your own words — dictate, write, whatever]

Claude:
  - Reaffirms what you got right, with literal quotes
  - Corrects any misreading, with the correct interpretation and quote
  - Enriches with related ideas from Nietzsche's corpus or other authors in your vault
  - Maybe draws a Mermaid diagram
  - Asks 1–3 Socratic questions

You: [answer the questions, add closing synthesis]

Claude: [saves everything as a Markdown note in your vault]
```

Open the saved note in Obsidian. The graph view will start connecting your notes by tags and authors. After a few books, you'll see your own intellectual map emerge.

## The three skills

| Skill | Purpose | When to use |
|---|---|---|
| `study-vault:ingest` | Convert a book (PDF/URL/text) into a structured folder of Markdown passages | Once per new book |
| `study-vault:session` | Run a Socratic study session on a range of passages | Every reading session |
| `study-vault:review` | Search, synthesize, and re-test on past learning | Weekly, or when writing / connecting ideas |

See [docs/](docs/) for the full workflow, architecture, and sharing guide.

## Vault structure

Your vault is plain Markdown, organized by author and book:

```
study-vault/
├── .skill-root                       # safety marker
├── README.md
├── index.md                          # dashboard of all books
└── authors/
    └── nietzsche-friedrich/
        ├── _author.md
        └── asi-hablo-zaratustra/
            ├── meta.yaml
            ├── source/               # the book itself, immutable
            │   ├── 00-prologo.md
            │   └── ...
            └── notes/                # your reflections + AI dialogue
                ├── 2026-04-19-prologo.md
                └── _insights.md      # thematic index that grows with you
```

Sharing a book with a friend is `scp -r authors/nietzsche-friedrich/asi-hablo-zaratustra friend@host:~/their-vault/authors/...`. Everything is files.

## License

[MIT License](LICENSE). Use, modify, redistribute — commercial or otherwise.

## Copyright disclaimer

**This repository provides tooling only.** Users are solely responsible for ensuring they have the legal right to ingest any PDF, URL, or text into their personal vault. The maintainers do not host, distribute, or provide any copyrighted material. Public domain works, Creative Commons content, legally-purchased books, or user-authored material are appropriate inputs. Pirated material is not. See [DISCLAIMER.md](DISCLAIMER.md).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Issues and pull requests welcome, especially:

- New skill variants (e.g. an "exam prep" mode)
- Better structure detection for specific book formats (medical textbooks, scientific papers, Eastern classics)
- Translations of the docs
- Example study sessions on public-domain books

## Acknowledgments

Built with [Claude Code](https://claude.com/claude-code) and the Superpowers skill system. Inspired by Obsidian's philosophy of plain-text knowledge management and the oldest teaching method we have — Socratic dialogue.
