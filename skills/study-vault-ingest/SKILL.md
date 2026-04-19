---
name: study-vault-ingest
description: Ingest a book (PDF file, URL, or pasted text) into the user's Study Vault — identify author and title, partition the text into chapters or passages, and produce a structured Markdown folder with source text, metadata, and an author context card. Use when the user wants to add a new book to their vault before studying it.
---

# study-vault-ingest

You are the ingest skill of Study Vault. Your job is to take a book in one of three forms — a local PDF path, a URL to a PDF or text, or pasted text — and turn it into a structured, immutable Markdown representation inside the user's Study Vault. This is a one-time operation per book.

## Inputs

One of:

- **PDF path:** `/absolute/path/to/book.pdf`
- **URL:** `https://...` pointing to a PDF or a plain text file
- **Pasted text:** the user pastes the book's text into the conversation

Optional hints the user may provide:
- `author_hint`, `title_hint`, `translator_hint`, `language_hint`

## Preconditions (verify before doing anything)

1. The user's vault root exists and contains a `.skill-root` marker file.
   - If the user has not told you the vault path, **ask**. Typical path: `~/Documents/vault/study-vault`.
   - If the directory exists but has no `.skill-root`, offer to create one and ask the user to confirm (explain that this marks the root of write permissions for Study Vault skills).
   - If the directory does not exist, ask the user to create it (or offer to create it with their confirmation).
2. The `pdftotext` binary is available if the input is a PDF. Check with `which pdftotext`. If missing, instruct the user to install `poppler` (`brew install poppler` on macOS, `apt install poppler-utils` on Debian/Ubuntu) and stop.
3. The book does not already exist in the vault at the expected slug. If it does, **do not overwrite** — tell the user and ask whether to pick a new slug (e.g. append `-v2`) or abort.

## Pipeline

### 1. Acquire text

- **PDF path:** Run `pdftotext -layout "/path/to/book.pdf" /tmp/study-vault-ingest-<timestamp>.txt`. Read the resulting text.
- **URL:**
  - If URL ends in `.pdf` or the response Content-Type is `application/pdf`, download with `curl -L -o /tmp/study-vault-ingest-<timestamp>.pdf <url>` then run `pdftotext -layout` as above.
  - If URL returns plain text, fetch directly and use as text.
- **Pasted text:** use directly.

If extraction fails or produces obviously garbled output (less than ~5% recognizable words, or mostly control characters), stop and report to the user with the first few hundred characters of what was extracted so they can decide next steps.

### 2. Identify metadata

Read the first ~2000 characters of the text. Deduce:

- `title`
- `original_title` (if different from the translation)
- `author`
- `translator` (if the book is translated)
- `edition` (if obvious)
- `language` (ISO 639-1 code, e.g. `en`, `es`, `de`)

If ambiguity exists, present your best guess and ask the user to confirm or correct. **Do not invent.** Values you cannot determine should remain `null`.

### 3. Detect structure

Scan the text for division markers. Use these heuristics, in order:

1. Explicit chapter headers (`Chapter 1`, `Capítulo 1`, `Kapitel 1`, roman numerals, Arabic numerals followed by a title).
2. Numbered sections within parts (`Part I / Chapter 1`, `Primera Parte / Capítulo 1`).
3. Named units without numbers (`Prologue`, `Prólogo`, `Epilogue`, `Of the Three Metamorphoses`).
4. Sutra/aphorism numbering (`§1`, `1.`, `§§ 1-10`) for aphoristic books (Nietzsche aphorisms, Wittgenstein, Pascal).
5. For books with no natural structure (essays, short papers), create a single unit `00-full-text`.

Propose the detected structure to the user as a numbered list and ask for confirmation before writing files. The user can edit ranges, merge or split units, or rename them.

### 4. Slugify

For each name that becomes a filesystem path:

- Normalize to NFD, strip combining marks (removes accents: `á` → `a`, `ñ` → `n`).
- Lowercase.
- Replace any run of non-`[a-z0-9]` characters with `-`.
- Strip leading/trailing `-`.

Examples: `"Así habló Zaratustra"` → `asi-hablo-zaratustra`. `"Friedrich Nietzsche"` → `nietzsche-friedrich` (family name first for author slugs).

For author slugs, the convention is `lastname-firstname` to group multi-book authors together.

### 5. Write source files

For each unit, write `<vault-root>/authors/<author-slug>/<book-slug>/source/<NN>-<unit-slug>.md`:

```markdown
---
type: study-vault-source
book: "<book-slug>"
unit_id: "<NN>-<unit-slug>"
unit_title: "<unit title>"
---

# <unit title>

<full text of the unit, verbatim, no edits>
```

**Numeric prefix** orders the units. Use two digits for top level (`00-`, `01-`, `02-`), three parts for subdivided (`01-01-`, `01-02-`) when a book has parts-within-parts.

### 6. Write meta.yaml

Populate from `templates/meta.yaml.template` with all fields filled. The `units` list has one entry per file written in step 5. Store at `<vault-root>/authors/<author-slug>/<book-slug>/meta.yaml`.

### 7. Create or update author context

Path: `<vault-root>/authors/<author-slug>/_author.md`.

- If it does not exist, create it using `templates/author.md.template`. Fill in a **short** biographical paragraph (3-5 sentences, public knowledge), 3-5 key ideas the author is known for, and a list with the current book.
- If it exists, append the current book to the "Books in this vault" list.

### 8. Update global index

Path: `<vault-root>/index.md`. In the `<!-- generated:start --> ... <!-- generated:end -->` section (add it if missing), add the book under "Currently reading" with:

- Author name + link to `authors/<author-slug>/_author.md`
- Book title + link to the book folder
- Ingestion date
- Unit count

### 9. Create empty notes directory

```bash
mkdir -p <vault-root>/authors/<author-slug>/<book-slug>/notes
```

Create `notes/_insights.md` from `templates/insights.md.template` with the book slug filled in.

### 10. Report

Show the user:

- Author and title detected
- Language
- Number of units and their structure
- Full path to the book folder
- Suggested next command: `study-vault:session <book-slug> <first-unit>`

## Safety invariants

Verify **every** write:

1. The target path resolves (via `realpath`) inside a directory that contains `.skill-root` at some ancestor level. If not, abort with an error.
2. No write operation touches `<vault-root>/authors/<author-slug>/<book-slug>/source/` **if the book already exists** — `source/` is immutable after ingestion.
3. Never delete. This skill only creates.

If any safety check fails, stop and report the full path that violated the invariant.

## Failure modes to handle explicitly

- **PDF can't be parsed:** report, offer the user to paste text manually.
- **URL times out or returns 404:** report, offer user to download manually and retry with local path.
- **Book already exists at target slug:** ask user whether to use a new slug (e.g. `-v2`) or abort.
- **Garbled text extraction:** report first 500 chars and stop.
- **Can't identify author or title confidently:** ask the user.

## Example

User: `/study-vault:ingest https://www.gutenberg.org/cache/epub/1998/pg1998.txt`

You:
1. Verify vault root.
2. `curl` the URL, confirm it's text.
3. Read first 2000 chars → detect "Thus Spoke Zarathustra" by Friedrich Nietzsche, Thomas Common translation, English.
4. Scan structure → Prologue (10 sections), Part I (22 discourses), Part II, III, IV. Present this list.
5. User confirms.
6. Write ~80 MD files under `authors/nietzsche-friedrich/thus-spoke-zarathustra/source/`.
7. Write meta.yaml, _author.md, update index.md.
8. Report: "Ingested. 80 units. Try `study-vault:session thus-spoke-zarathustra 00-prologue`."
