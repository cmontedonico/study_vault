# Contributing to Study Vault

Thanks for wanting to help. Study Vault is small, intentionally so — it's designed to be understood in an afternoon and modified to fit anyone's way of studying.

## What kind of contributions are welcome

- **Bug fixes in skill prompts** — if a skill misbehaves (writes outside the vault, hallucinates citations confidently, fails on a particular book format), open an issue with the transcript or a minimum repro.
- **Better structure detection** — ingesting medical textbooks, scientific papers with equations, Eastern classics with sutras, or poetry volumes with stanzas may need special handling. A PR that adds a heuristic or example improves the skill for everyone.
- **New skills that compose with the three existing ones** — flashcard generator, essay-from-insights, exam prep mode, re-reading companion. Keep each skill single-purpose.
- **Documentation and translations** — clearer getting-started guides, translations of the docs, worked examples on famous public-domain books.
- **Example study sessions** — a fleshed-out session on a canonical work is incredibly useful for new users. We have Zarathustra; we'd love Marcus Aurelius, Sun Tzu, Feynman Lectures, etc.

## What is out of scope

- **RAG / vector database integration** in the core skills. The v1 principle is plain Markdown. A separate plugin-skill that adds search via a vector store would be fine, but it shouldn't replace the MD-first approach.
- **Web UI.** Study Vault is Claude Code + Obsidian. If you want a web UI, fork.
- **Anything that writes outside the vault root.** The `.skill-root` boundary is a core safety guarantee.

## Development workflow

1. Fork and clone.
2. Create a branch: `git checkout -b feature/better-medical-ingest`.
3. Edit the relevant `SKILL.md` or docs.
4. Test by running `./install.sh` to register your forked plugin, or launch Claude Code with `claude --plugin-dir /path/to/your/fork` for a one-off test.
5. If your change affects behavior, update `docs/session-workflow.md` or the relevant doc.
6. Open a PR with: what you changed, why, and a transcript showing it working.

## Skill design principles

When editing or adding skills, follow these principles:

1. **Never write outside the vault root.** Every skill verifies `.skill-root` before any write.
2. **Never silently overwrite user notes.** If a note for a session exists, ask before appending or rotating.
3. **Cite the source.** Corrections and enrichments reference `source/` by passage, not memory.
4. **The user writes first.** Never lead with AI-generated opinions that could bias the user's own thinking.
5. **Fail loudly.** If a skill can't do its job (PDF won't parse, URL is dead), say so clearly. Don't fake it.

## Code of conduct

Be kind. This project exists to help people learn. Interactions should reflect that.

## License of contributions

By submitting a PR you agree that your contribution is licensed under the same [MIT License](LICENSE) as the rest of the project.
