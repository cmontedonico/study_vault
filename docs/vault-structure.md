# Vault Structure

This doc explains every file and folder the Study Vault skills touch, and what each one is for.

## Vault root

```
study-vault/
├── .skill-root
├── README.md
├── index.md
└── authors/
```

- **`.skill-root`** — presence of this file marks "you may write here". If you ever want to move the vault, move this file with it. If you want to make a sub-vault that the skills cannot touch, don't put `.skill-root` in it.
- **`README.md`** — human-readable explanation of what this folder is, for anyone (including future you) who opens it cold.
- **`index.md`** — global dashboard. Hand-editable sections coexist with machine-generated sections bounded by `<!-- generated:start -->` / `<!-- generated:end -->`. The skills only rewrite content between those markers.

## Authors folder

```
authors/
├── nietzsche-friedrich/
│   ├── _author.md
│   ├── asi-hablo-zaratustra/
│   └── mas-alla-del-bien-y-del-mal/    # if/when a second book is ingested
└── catmull-ed/
    └── creativity-inc/
```

### Author folder naming

Slug format: `lastname-firstname`. Accents and special characters are stripped (`García` → `garcia`). Multi-word last names keep the hyphen within: `garcia-marquez-gabriel`. If multiple authors share a slug, append a disambiguator (`dumas-alexandre-pere`, `dumas-alexandre-fils`).

### `_author.md`

Created the first time a book by that author is ingested. Contains:

- A short biographical paragraph (public-domain knowledge)
- 3-5 key ideas the author is known for
- A list of books by this author currently in your vault

The skill that creates it is `study-vault:ingest`. You can edit it freely — your edits survive future ingests (the skill only touches the "Books in this vault" section between generation markers).

## Book folder

```
asi-hablo-zaratustra/
├── meta.yaml
├── source/
│   ├── 00-prologo.md
│   ├── 01-primera-parte-01-tres-transformaciones.md
│   ├── 01-primera-parte-02-catedras-virtud.md
│   └── ...
└── notes/
    ├── 2026-04-19-prologo.md
    ├── 2026-04-20-01-tres-transformaciones.md
    └── _insights.md
```

### `meta.yaml`

Typed metadata. Skills read and write the `progress` section. Other fields are set at ingestion and remain stable.

```yaml
title: Así habló Zaratustra
original_title: Also sprach Zarathustra
author: Friedrich Nietzsche
author_slug: nietzsche-friedrich
translator: null
edition: null
language: es
source_type: pdf_url
source_reference: https://www.argentina.gob.ar/...
ingested_at: 2026-04-19
ingested_by: study-vault:ingest
units:
  - id: 00-prologo
    title: Prólogo
    range: "Prólogo, pasajes 1-10"
  - id: 01-primera-parte-01-tres-transformaciones
    title: De las tres transformaciones
    range: "Primera parte, discurso 1"
  # ...
progress:
  last_studied_unit: 00-prologo
  last_studied_at: 2026-04-19
  units_studied:
    - 00-prologo
tags: [filosofia, nietzsche]
```

### `source/`

The book as ingested. One Markdown file per unit. Each file has a small YAML frontmatter plus the unit's text verbatim.

**These files are immutable.** Do not edit them by hand. If you want to correct a translation mistake in the source, use a different book slug and re-ingest.

Filename format: `<NN>-<unit-slug>.md`, where `NN` is a zero-padded numeric prefix that preserves reading order. For subdivided books: `<PP>-<NN>-<unit-slug>.md` (part number, then within-part).

### `notes/`

Your notes. One file per study session, named `YYYY-MM-DD-<unit-slug>.md`.

If you study the same passage twice on the same day, the second session becomes `YYYY-MM-DD-<unit-slug>-2.md`. If you study the same passage weeks apart, each session gets its own file — reading the unit twice is common and valuable.

### `notes/_insights.md`

Thematic index for this book. Structure:

```markdown
# Insights — Thus Spoke Zarathustra

## Death of God
- [[2026-04-19-prologue]] — the old saint in the forest hasn't heard the news yet; why this matters for who can receive the message
- [[2026-04-22-prologue-6-10]] — the townspeople's reaction shows the prophet cannot be heard by those still inhabiting the old order

## Eternal recurrence
- [[2026-05-02-part-3-10-vision-and-riddle]] — recurrence as a test of what you are willing to live with

## Last man vs Superman
- [[2026-04-19-prologue]] — first statement of the opposition, framed as bridge-vs-resting-place
```

Entries are added by `study-vault:session`. You can hand-edit — reorder sections, add your own commentary, link out to other books — and the skill will preserve your edits when it appends new session links.

## Cross-vault conventions

- **Tags in frontmatter** use kebab-case without `#` prefix; Obsidian indexes them.
- **Wiki-links** (`[[note-name]]`) between notes use the note's filename without extension. Same-book references can omit the book path; cross-book references include it: `[[authors/nietzsche-friedrich/asi-hablo-zaratustra/notes/2026-04-19-prologue]]`.
- **Dates** are ISO 8601 (`YYYY-MM-DD`) everywhere.

## Philosophy of the structure

Plain Markdown + typed YAML + author/book hierarchy means:

- **Grep works.** `grep -r "eternal recurrence" ~/Documents/vault/study-vault/` returns every place you've thought about the concept.
- **Obsidian works.** The vault is just a vault.
- **Git works.** You can version-control your study vault if you want.
- **Sharing works.** A single book is a folder you can zip or rsync.
- **The future works.** If RAG, full-text search, or a web UI come later, they layer on top of the same structure.
