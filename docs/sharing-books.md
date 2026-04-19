# Sharing Books and Notes

One of Study Vault's core properties is that your vault is plain files. Sharing is as simple as moving files.

## Share a book's source only

Give someone the text of a book (that *you* have the right to share — see [DISCLAIMER](../DISCLAIMER.md)) plus its structure, without your notes.

```bash
# From your vault:
cd ~/Documents/vault/study-vault
rsync -av authors/nietzsche-friedrich/thus-spoke-zarathustra/ \
  user@host:~/Documents/vault/study-vault/authors/nietzsche-friedrich/thus-spoke-zarathustra/ \
  --exclude 'notes/*'
```

They get:

- `meta.yaml` (metadata)
- `source/` (the book)

They do **not** get:

- Your personal notes in `notes/*`

They can now run `/study-vault:session thus-spoke-zarathustra prologue 1-5` on their side and produce their own notes.

## Share a book's source + your notes

If you want to share what you learned, include `notes/` too:

```bash
rsync -av authors/nietzsche-friedrich/thus-spoke-zarathustra/ \
  user@host:~/Documents/vault/study-vault/authors/nietzsche-friedrich/thus-spoke-zarathustra/
```

Be aware: your notes contain your personal thinking. Share only with people you're comfortable reading them.

## Share an author's context card

If you've written a rich `_author.md` for Feynman with key ideas, reading lists, and links, that's shareable on its own:

```bash
rsync -av authors/feynman-richard/_author.md \
  user@host:~/Documents/vault/study-vault/authors/feynman-richard/_author.md
```

## Share the whole vault

Your vault is portable. Rsync, tarball, git-push, Syncthing, Dropbox — whatever you use already works:

```bash
tar czf my-study-vault.tar.gz ~/Documents/vault/study-vault
```

Only share the whole vault with people who should see everything you've thought.

## Publishing notes

If you want to publish a note or a set of notes to the web (Medium, a personal blog, a Discord):

- Check first that all your quotes are from public-domain or fair-use sources.
- Export the specific note(s) as plain Markdown. Obsidian has built-in publish options.
- Strip frontmatter and wiki-links before publishing on a non-Obsidian platform.

## Receiving a book from someone

When someone sends you a book folder, drop it into your vault:

```bash
# You receive authors/feynman-richard/lectures-on-physics/
mv feynman-richard ~/Documents/vault/study-vault/authors/feynman-richard
```

You can immediately run sessions on it:

```
/study-vault:session lectures-on-physics chapter-1
```

If they also sent their `_author.md`, it becomes your author card. If you already had one for that author, merge by hand — the skills won't resolve conflicts automatically.

## Building a shared study library

A reading group might maintain a shared git repo of book sources:

```
shared-library/
└── authors/
    ├── plato/
    │   ├── _author.md
    │   ├── meno/
    │   │   ├── meta.yaml
    │   │   └── source/
    │   └── theaetetus/
    ├── aristotle/
    └── ...
```

Each member clones this into their own vault. Their notes stay private on their own machine. The shared sources stay canonical.

Use `.gitignore` to exclude `notes/` from the shared repo:

```gitignore
authors/*/**/notes/
```

## Disclaimer

Re-read [DISCLAIMER.md](../DISCLAIMER.md) before sharing anything derived from copyrighted material. The law varies by jurisdiction. Default to public-domain or your own writing.
