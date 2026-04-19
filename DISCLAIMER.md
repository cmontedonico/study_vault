# Disclaimer

## Copyright and legality of inputs

**Study Vault is tooling only.** This repository and its maintainers:

- Do **not** host, distribute, bundle, or provide access to any copyrighted text, PDF, audio, or other media.
- Do **not** provide URLs or references to pirated content.
- Do **not** endorse or facilitate circumvention of digital rights management.

When you use Study Vault to ingest a book, you are moving content from a source *you have chosen and supplied* into your *own local vault*, on your *own machine*. The legality of that operation depends entirely on the source and on the copyright status of the content.

### Appropriate inputs

- Works in the public domain (Project Gutenberg, Standard Ebooks, government archives of expired-copyright texts)
- Works published under Creative Commons or other permissive licenses
- Books you have legally purchased (in DRM-free formats or via legally-extracted text from DRM-locked formats, where local law permits)
- Your own writing, lecture notes, research papers, or other original material
- Academic materials you have legitimate access to (through your institution, authored by you or a co-author, etc.)

### Inappropriate inputs

- PDFs or texts obtained from piracy sites or illegal redistribution
- Copyrighted material circumvented from DRM in jurisdictions that prohibit this
- Proprietary material you do not have a right to reproduce or store
- Material under embargo, NDA, or other contractual restriction

### Your responsibility

Using Study Vault with a particular piece of content is your decision and your responsibility. The tool has no way to know whether a PDF at a given URL is public-domain, licensed to you, or pirated — only you can know that. By using this software you confirm that you have the right to use whatever content you choose to ingest.

If you are unsure about the status of a work, consult:

- [Project Gutenberg](https://www.gutenberg.org) for known public domain works
- [Standard Ebooks](https://standardebooks.org) for curated public domain
- The copyright office of your country for questions about specific works
- A qualified lawyer for questions specific to your jurisdiction

## Warranty

Study Vault is provided **as-is** under the MIT License. There is no warranty of fitness for any purpose, no guarantee of correctness of the AI's interpretations, citations, or corrections, and no assurance that your data will be preserved across software changes.

The AI may hallucinate — it may misattribute quotes, confuse editions, or assert things confidently that are wrong. **Always verify important claims against the source text.** Study Vault's `source/` folder is designed exactly for this: the text is stored immutably so you can always go back to it.

## Privacy

Study Vault runs locally on your machine. The content you ingest does not leave your machine except when (a) Claude Code sends it to Anthropic's models as part of a conversation (subject to Anthropic's data policies), and (b) if you choose to push your vault to a remote git repository.

**Do not push your vault to a public repository** unless you are sure the content is public-domain or you have authored it yourself.
