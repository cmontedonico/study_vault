# Study Vault Architecture

Study Vault has almost no code. It is packaged as a Claude Code plugin; the three "skills" are markdown prompt files inside `skills/` of the plugin. The vault is plain markdown on disk. The intelligence lives in (a) how the skills are prompted and (b) the structural invariants enforced by the skills.

## Components

### 1. Skills

Three markdown files, each with YAML frontmatter (`name`, `description`) and a body that instructs Claude on exactly what to do:

- `skills/ingest/SKILL.md` → invoked as `/study-vault:ingest` — one-time ingestion of a book
- `skills/session/SKILL.md` → invoked as `/study-vault:session` — a single Socratic session on a passage
- `skills/review/SKILL.md` → invoked as `/study-vault:review` — search and reinforcement across the vault

The skills are designed to be readable. Anyone can open them, understand what's happening, and fork to change the tutor's behavior.

### 2. Vault

Plain filesystem:

```
study-vault/
├── .skill-root               # marker
├── README.md
├── index.md                  # dashboard (partially generated)
└── authors/
    └── <author-slug>/
        ├── _author.md        # author context card
        └── <book-slug>/
            ├── meta.yaml     # metadata + progress
            ├── source/       # immutable book text, one MD per unit
            └── notes/        # user's notes + theme index
```

### 3. Templates

In `templates/` of the repo. The skills read these when creating files and interpolate values. Users can customize templates to change note layout.

### 4. Install script

`install.sh` is a short bash script that registers the plugin with Claude Code (by symlinking the repo into `~/.claude/plugins/study-vault` and updating the user's settings). That's it. No runtime.

## Data flow

### Ingest

```
PDF/URL/text  →  pdftotext  →  raw text
                                   ↓
                         LLM parses first 2000 chars
                                   ↓
            metadata (author, title, language)
                                   ↓
                    LLM + heuristics detect structure
                                   ↓
                   user confirms → slugify + write
                                   ↓
          source/*.md   +   meta.yaml   +   _author.md   +   index.md update
```

### Session

```
meta.yaml + source/*.md  →  context loaded
                               ↓
                   user explains (elicited first)
                               ↓
         LLM produces: reaffirm + correct + enrich + diagram + questions
                               ↓
                   user answers + synthesizes
                               ↓
            notes/YYYY-MM-DD-*.md   +   _insights.md update   +   meta progress
```

### Review

```
filter (topic/book/author)  →  scan _insights.md and notes/*.md
                                       ↓
                              synthesize results
                                       ↓
                         if reinforce: pose past position
                                       ↓
                              user responds
                                       ↓
                     notes/YYYY-MM-DD-review-*.md
```

## Invariants

### The `.skill-root` invariant

Every skill verifies, before any write, that the target path resolves (via `realpath`) inside a directory that has `.skill-root` at some ancestor level. This prevents:

- Accidentally writing into the wrong vault
- Writing outside any vault if a path is malformed
- Writing into shared system folders if the user's shell expands things unexpectedly

The check is cheap and run per-write. Failing it aborts with a clear error.

### Immutability of `source/`

Once a book is ingested, `source/*.md` files are never rewritten. This means:

- Quotes in notes can be trusted to match the source the user has.
- Multiple re-readings produce multiple notes without touching the source.
- Sharing `source/` with a friend guarantees they have the exact text you studied.

Re-ingesting a book (e.g. with a different translation) uses a different book slug (e.g. `thus-spoke-zarathustra-kaufmann`) rather than overwriting.

### Append-only `_insights.md`

The thematic index grows. Sessions add entries; review-mode adds links. Nothing deletes. This makes `_insights.md` the canonical "what has this person thought about?" for a book.

### User notes are user-owned

The skills append to `notes/`. They never rewrite a user note after it's saved. If the user edits a note by hand in Obsidian, the skill respects it — it just adds new notes next to it.

## Why no RAG (yet)

Study Vault v1 is deliberately plain Markdown. Reasons:

1. **Legibility.** Everything is readable by humans and by grep.
2. **Portability.** Your vault works with Obsidian, with `find`, with `git grep`, forever.
3. **Obsidian graph view** already gives 80% of the value of a vector index for free, via tags and `[[wikilinks]]`.
4. **The LLM is the retriever.** With a well-organized vault and `_insights.md` theme indexes, Claude's loading of relevant context is already very good for a single user's vault.

A RAG layer can be added later as an optional skill (`study-vault-search-rag` or similar) without changing any of the core data.

## Why three skills, not one

Single-purpose skills are easier to:

- Prompt precisely (each has one job)
- Debug (failure modes are scoped)
- Fork (replace just the one you want to change)
- Compose (a future `study-vault-flashcards` skill reads `notes/` alongside `session`)

## Extending Study Vault

See [CONTRIBUTING.md](../CONTRIBUTING.md) for what kinds of extensions are welcome.
