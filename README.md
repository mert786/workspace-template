# workspace-template

Shared standards for the workspace: style guide, formatter configs and templates.
Change a rule here once – `init.sh` brings it into new areas and projects, `init.sh update` into existing ones.

## Contents

| Path | Purpose |
|---|---|
| `STYLE.md` | The style guide – copied to the workspace root |
| `common/` | Configs every area and project gets: `.editorconfig`, `.gitattributes`, `.markdownlint-cli2.jsonc` |
| `area/` | Skeleton of an Obsidian area: `.obsidian/`, `_templates/`, `_task-notes/`, `.gitignore`, README and CLAUDE.md templates |
| `templates/notes/` | Note templates per profile: `tech/` (EN), `din/` (DE), `orga/` (DE) |
| `project/base/` | Files every code project gets: README, CLAUDE.md, `.gitignore`, `.pre-commit-config.yaml` |
| `project/<type>/` | Extras for `cpp`, `python`, `flutter` |
| `init.sh` | Setup script (run in Git Bash on Windows) |

## Usage

```bash
./init.sh area    ../../areas/<name> <de|en> [tech|din|orga]
./init.sh project ../<name> <cpp|python|flutter|generic>
./init.sh update  ../../areas/<name>    # after changing something in common/
```

Existing files are never overwritten (except the `common/` files by `update`).

For Flutter: run `flutter create` first, then `init.sh project` – it adds the configs without touching the generated files.
