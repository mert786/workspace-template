# Workspace – instructions for Claude

This is a personal workspace set up from `workspace-template`.
Talk to the user in **German**.

## Rules (apply everywhere)

- **Folder names are always English** (lowercase, kebab-case).
- Note language: `projects/` and `hub/tech-stack` → English;
  `hub/ad-din` and `hub/self-orga` → German.
- **One place per thing:** notes in an area, code in a repo, every document
  exists exactly once. Never copy – link.
- Large files (PDFs, books, audio, video) live next to their notes in a
  `_files/` subfolder (e.g. `lessons/tehzibullisan/_files/`); personal
  documents in `self-orga/_documents/`. Both are **git-ignored** and
  backed up to the NAS. Never create a separate parallel tree for files.
- Every top-level and area folder has a `README.md`
  (purpose · what belongs here · what not · conventions).
- Never open files in `hub/self-orga/_documents/` unless the user asks.
- Don't touch `tools/` (portable apps).
- **Formatting:** follow `STYLE.md` (configs: `.editorconfig`, `.markdownlint-cli2.jsonc`).
- New areas/projects: `projects/workspace-template/init.sh`.
- Ask before deleting anything.
