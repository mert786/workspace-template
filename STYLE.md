# Style guide

One formatting standard for every note, document and line of code in the workspace.
Tools enforce it automatically – this file explains the rules and where they are configured.

## Markdown

| Rule | Example |
|---|---|
| Exactly **one** blank line between paragraphs, and before/after headings, lists, code blocks, tables and callouts | – |
| Never two blank lines in a row | – |
| Headings with `#`, one `#` heading per file, no skipped levels | `#` → `##` → `###` |
| Bullet lists with `-`, nested lists indented by **2 spaces** | `- item` / `  - sub item` |
| Numbered lists counted up | `1.` `2.` `3.` |
| *Italic* with `*`, **bold** with `**` | `*text*`, `**text**` |
| Code blocks fenced with three backticks and a language | ` ```cpp ` |
| No hard line breaks inside a paragraph – one paragraph = one line | – |
| File ends with exactly one newline, line endings LF, encoding UTF-8 | – |

### Frontmatter

- Every note created from a template has frontmatter; the field order of the template is kept.
- `type:` always comes first – it tells tools and Claude what kind of note it is.
- Dates as `YYYY-MM-DD`.

### File and folder names

- **No spaces in any file or folder name.** Folders: English, lowercase, kebab-case (`youth-meeting`, `property-tax`). Files: `_` instead of spaces (`01_Einleitung.md`, `Die_Stufe_des_Iḥsān.md`).
- Note file names follow the language of the area; language versions end with `_DE` / `_TR`.
- Documents: `YYYY-MM-DD_Description.pdf`.

### Large files

PDFs, books, recordings and slides sit next to their notes in a `_files/` subfolder of the topic (`lessons/<course>/_files/`, `books/cpp/_files/`). `_files/` and `media/` are git-ignored; video and audio are ignored everywhere. Personal documents: `self-orga/_documents/`.

### Learning cards

One card per line, anywhere in a note: `Question::Answer`.
Compatible with the Obsidian *Spaced Repetition* plugin and the planned learn app.

## Obsidian-specific syntax

Used on purpose, but other tools may not understand it. If the workspace ever moves to another tool, these need converting:

| Syntax | Purpose | Portability |
|---|---|---|
| `[[Note]]`, `[[Note\|Alias]]` | wiki links | supported by many tools (Logseq, Foam, Zettlr …) |
| `![[file.png]]` | embeds | partially supported |
| `> [!note] Title` | callouts | GitHub supports the basic ones; others render them as quotes |
| `^p12` | block IDs | Obsidian only |
| `#tag/sub` | nested tags | widely supported |
| `_task-notes/`, TaskNotes frontmatter | TaskNotes plugin | Obsidian only |

## Code

| Language | Formatter / linter | Config | Indent |
|---|---|---|---|
| C++ | clang-format, clang-tidy | `.clang-format`, `.clang-tidy` | 4 spaces, max. 100 columns |
| Python | ruff | `pyproject.toml` | 4 spaces, max. 100 columns |
| Dart / Flutter | `dart format`, flutter_lints | `analysis_options.yaml` | 2 spaces |
| everything else | EditorConfig | `.editorconfig` | 2 spaces |

All code, comments, docs and commit messages in `projects/` are in English.

## Enforcement

| Where | How |
|---|---|
| VS Code | EditorConfig + markdownlint extensions, format on save |
| Obsidian (PC and Android) | **Linter** plugin, lint on save – settings below |
| Git (projects) | `pre-commit` hooks from `.pre-commit-config.yaml` |
| Claude Code | reads this file via `CLAUDE.md` |

### Obsidian Linter settings

*Linter* is preinstalled and preconfigured in every area (`.obsidian/plugins/obsidian-linter/data.json`, copied from the template). *Lint on save* is on. Ignored folders: `_task-notes`, `_templates`, `_files`, `media`, `_documents`.

Enabled rules: YAML array format and blank line after YAML · header increment, headings start at line start · `-` bullets, ascending numbered lists, `*` emphasis, `**` strong · one blank line around headings, paragraphs, blockquotes, code fences, tables, rules · no consecutive blank lines · no trailing spaces · newline at document end · clean-up on paste.

Deliberately off: capitalize headings (German), quote style (would break „…“), auto-correct (English only), YAML timestamps, file-name heading.

Changing a rule: change it in the template (`hub-area/.obsidian/plugins/obsidian-linter/data.json`) and run `init.sh update` for each area.

Editor (`.obsidian/app.json`): indent with 2 spaces, no tabs. Hotkeys (`.obsidian/hotkeys.json`): **F1** and **Ctrl+P** open the command palette.
