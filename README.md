# workspace-template

Shared standards for the workspace: style guide, formatter configs and templates.
Everything needed to set up the workspace from scratch. Change a rule here once – `init.sh` brings it into new areas and projects, `init.sh update` into existing ones.

## Contents

| Path | Purpose |
|---|---|
| `STYLE.md` | The style guide – copied to the workspace root |
| `workspace/` | Workspace skeleton: root `CLAUDE.md`, `README.md`, READMEs for `hub/`, `projects/`, `tools/`, `tmp/` |
| `common/` | Configs every area and project gets: `.editorconfig`, `.gitattributes`, `.markdownlint-cli2.jsonc` |
| `hub-area/` | Skeleton of a hub area: `.obsidian/` (plugins incl. Linter rules, Obsidian Git sync every 10 min + pull on startup, hotkeys F1/Ctrl+P, editor settings), `_templates/`, `_task-notes/`, `.gitignore`, README and CLAUDE.md templates |
| `templates/notes/` | Note templates per profile: `tech/` (EN), `din/` (DE), `orga/` (DE) |
| `templates/extra/` | Extra files per profile – `orga/.claude/settings.json` blocks Claude from `_documents/` |
| `project/base/` | Files every code project gets: README, CLAUDE.md, `.gitignore`, `.pre-commit-config.yaml` |
| `project/<type>/` | Extras for `cpp`, `python`, `flutter` |
| `init.sh` | Setup script (run in Git Bash on Windows) |

## Usage

```bash
./init.sh workspace ~/new-workspace           # whole skeleton on a new machine
./init.sh hub-area    ../../hub/<name> <de|en> [tech|din|orga]
./init.sh project ../<name> <cpp|python|flutter|generic>
./init.sh update  ../../hub/<name>    # after changing a rule, plugin or setting here
```

Existing files are never overwritten. `update` only overwrites shared configs and shared Obsidian settings (app, hotkeys, plugin list, plugin code, Linter rules) – never notes or other plugins' per-area data.

**Workflow for changes:** change it in an area in Obsidian → copy the file into `hub-area/.obsidian/` here → `init.sh update` for the other areas → commit.

For Flutter: run `flutter create` first, then `init.sh project` – it adds the configs without touching the generated files.
