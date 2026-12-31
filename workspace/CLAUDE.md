# Workspace – instructions for Claude

Personal workspace, set up from `workspace-template`.
Talk to the user in **German**.

## Structure

| Folder | Purpose | Start Claude Code here for … |
|---|---|---|
| `hub/tech-stack/` | Software/hardware knowledge, book notes, project devlogs (EN) | notes and learning |
| `hub/ad-din/` | Islamic studies, translations, lessons, sohba (DE) | translating, glossary, sohba |
| `hub/self-orga/` | Todos, cases with authorities, home, documents (DE) | private organization |
| `projects/<name>/` | One Git repo per code project (EN) | coding |
| `projects/workspace-template/` | Shared standards, `init.sh` | changing rules, plugins, settings |
| `tools/` | Portable apps – don't touch | – |
| `tmp/` | Scratch space | – |

Starting here (workspace root) is for cross-area work and organization.

## Rules (apply everywhere)

- **Folder names are always English** (lowercase, kebab-case).
- **Never spaces in file or folder names** – use `_` in file names (`01_Einleitung.md`).
- Note language: `projects/` and `hub/tech-stack` → English; `hub/ad-din` and `hub/self-orga` → German.
- **One place per thing:** notes in an area, code in a repo, every document exists exactly once. Never copy – link.
- Large files (PDFs, books, audio, video, slides) live next to their notes in a `_files/` subfolder (e.g. `lessons/tehzibullisan/_files/`); media without a topic in `hub/ad-din/media/`; personal documents in `hub/self-orga/_documents/`. All git-ignored, backed up to the NAS. Never create a separate parallel tree for files.
- Every top-level and area folder has a `README.md` (purpose · what belongs here · what not · conventions).
- Never open files in `hub/self-orga/_documents/` unless the user asks.
- **Formatting:** follow `STYLE.md` (configs: `.editorconfig`, `.markdownlint-cli2.jsonc`, Obsidian Linter).
- New areas/projects: `projects/workspace-template/init.sh`. Changing shared settings: change them in the template, then `init.sh update <area>`.
- The hub areas sync to GitHub automatically via Obsidian Git (every 10 min). Don't commit there by hand unless asked.
- Ask before deleting anything.
