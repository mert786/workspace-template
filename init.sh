#!/usr/bin/env bash
# workspace-template – set up a workspace, its hub areas and projects with the shared standards.
#
# Usage:
#   ./init.sh workspace <path>                             new workspace skeleton (hub/, projects/, tools/, tmp/)
#   ./init.sh hub-area  <path> <de|en> [tech|din|orga]       new area in hub/ (opened with Obsidian)
#   ./init.sh project   <path> <cpp|python|flutter|generic> new code project
#   ./init.sh update    <path>                             push shared configs + Obsidian settings to an existing area/project
#
# Existing files are never overwritten – except by `update` (shared configs and Obsidian settings only, never notes).
set -euo pipefail

TPL="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

die() { echo "Error: $*" >&2; exit 1; }
usage() { sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'; exit 1; }

# copy without overwriting
copy() { cp -rn "$1" "$2"; }

# replace {{KEY}} placeholders in a file: fill <file> KEY=value ...
fill() {
  local f="$1"; shift
  for kv in "$@"; do
    local k="${kv%%=*}" v="${kv#*=}"
    v="${v//\\/\\\\}"; v="${v//&/\\&}"; v="${v//|/\\|}"
    sed -i "s|{{$k}}|$v|g" "$f"
  done
}

copy_common() { for f in "$TPL"/common/.[!.]*; do copy "$f" "$1/"; done; }

cmd_hub_area() {
  local dest="${1:-}" lang="${2:-}" profile="${3:-}"
  [ -n "$dest" ] && [ -n "$lang" ] || usage
  [[ "$lang" =~ ^(de|en)$ ]] || die "language must be de or en"
  mkdir -p "$dest"
  local name; name="$(basename "$dest")"

  mkdir -p "$dest/.obsidian"
  for f in "$TPL"/hub-area/.obsidian/*; do
    case "$(basename "$f")" in workspace*.json) continue ;; esac
    copy "$f" "$dest/.obsidian/"
  done
  copy "$TPL/hub-area/_templates" "$dest/"
  copy "$TPL/hub-area/_task-notes" "$dest/"
  [ -e "$dest/.gitignore" ] || cp "$TPL/hub-area/.gitignore" "$dest/"
  copy_common "$dest"

  if [ -n "$profile" ]; then
    [ -d "$TPL/templates/notes/$profile" ] || die "unknown profile: $profile"
    mkdir -p "$dest/_templates/notes"
    for f in "$TPL/templates/notes/$profile"/*; do copy "$f" "$dest/_templates/notes/"; done
    [ -d "$TPL/templates/extra/$profile" ] && cp -rn "$TPL/templates/extra/$profile/." "$dest/"
  fi

  mkdir -p "$dest/_attachments"
  [ "$profile" = "orga" ] && mkdir -p "$dest/_documents"

  if [ "$lang" = de ]; then
    set -- H_PURPOSE=Zweck H_YES="Gehört hierher" H_NO="Gehört nicht hierher" H_CONV=Konventionen \
      LANG_RULE="Notizen auf Deutsch, Ordnernamen englisch" STYLE_RULE="Formatierung nach \`STYLE.md\` im Workspace" LANG_NAME=German
  else
    set -- H_PURPOSE=Purpose H_YES="What belongs here" H_NO="What doesn't" H_CONV=Conventions \
      LANG_RULE="Everything in English" STYLE_RULE="Formatting follows \`STYLE.md\` in the workspace" LANG_NAME=English
  fi
  for f in README.md CLAUDE.md; do
    if [ ! -e "$dest/$f" ]; then cp "$TPL/hub-area/$f" "$dest/$f"; fill "$dest/$f" NAME="$name" "$@"; fi
  done
  echo "Area '$name' ready in $dest – open it in Obsidian as a vault."
}

cmd_project() {
  local dest="${1:-}" type="${2:-}"
  [ -n "$dest" ] && [ -n "$type" ] || usage
  [[ "$type" =~ ^(cpp|python|flutter|generic)$ ]] || die "type must be cpp, python, flutter or generic"
  mkdir -p "$dest"
  local name; name="$(basename "$dest")"

  copy_common "$dest"
  for f in "$TPL"/project/base/* "$TPL"/project/base/.[!.]*; do
    [ -e "$dest/$(basename "$f")" ] || cp "$f" "$dest/"
  done

  local fmt="see STYLE.md"
  if [ "$type" != generic ]; then
    for f in "$TPL/project/$type"/* "$TPL/project/$type"/.[!.]*; do
      [ -e "$f" ] || continue
      case "$(basename "$f")" in
        .pre-commit-extra.yaml) grep -qF "$(sed -n 1p "$f")" "$dest/.pre-commit-config.yaml" || cat "$f" >> "$dest/.pre-commit-config.yaml" ;;
        .gitignore) cat "$f" >> "$dest/.gitignore" ;;
        *) [ -e "$dest/$(basename "$f")" ] || cp "$f" "$dest/" ;;
      esac
    done
    case "$type" in
      cpp) fmt="clang-format -i \$(git ls-files '*.cpp' '*.hpp' '*.h')" ;;
      python) fmt="ruff format . && ruff check --fix ." ;;
      flutter) fmt="dart format ." ;;
    esac
  fi
  for f in README.md CLAUDE.md; do fill "$dest/$f" NAME="$name" TYPE="$type" FORMAT_CMD="\`$fmt\`"; done

  [ -d "$dest/.git" ] || git -C "$dest" init -q -b main
  echo "Project '$name' ($type) ready in $dest."
  echo "Next: create the note hub/tech-stack/projects/$name.md and run 'pre-commit install' once."
}

cmd_workspace() {
  local dest="${1:-}"; [ -n "$dest" ] || usage
  mkdir -p "$dest"
  cp -rn "$TPL/workspace/." "$dest/"
  copy_common "$dest"
  [ -e "$dest/STYLE.md" ] || cp "$TPL/STYLE.md" "$dest/"
  echo "Workspace ready in $dest. Next: ./init.sh hub-area $dest/hub/<name> <de|en> [profile]"
}

# Obsidian files that are shared by all areas (plugin code + common settings).
# Plugin data.json files are per-area state and are NOT synced – except Linter rules and Git sync settings.
SHARED_OBSIDIAN=(app.json hotkeys.json community-plugins.json core-plugins.json appearance.json plugins/obsidian-linter/data.json plugins/obsidian-git/data.json)

cmd_update() {
  local dest="${1:-}"; [ -d "$dest" ] || usage
  for f in "$TPL"/common/.[!.]*; do cp "$f" "$dest/"; done
  if [ -d "$dest/.obsidian" ]; then
    for f in "${SHARED_OBSIDIAN[@]}"; do
      mkdir -p "$(dirname "$dest/.obsidian/$f")"; cp "$TPL/hub-area/.obsidian/$f" "$dest/.obsidian/$f"
    done
    for p in "$TPL"/hub-area/.obsidian/plugins/*/; do
      local n; n="$(basename "$p")"; mkdir -p "$dest/.obsidian/plugins/$n"
      for f in main.js manifest.json styles.css; do [ -e "$p$f" ] && cp "$p$f" "$dest/.obsidian/plugins/$n/"; done
      [ -e "$dest/.obsidian/plugins/$n/data.json" ] || { [ -e "$p/data.json" ] && cp "$p/data.json" "$dest/.obsidian/plugins/$n/"; }
    done
    [ -e "$dest/.gitignore" ] && cp "$TPL/hub-area/.gitignore" "$dest/.gitignore"
    echo "Shared configs and Obsidian settings updated in $dest – restart Obsidian there."
  else
    echo "Shared configs updated in $dest."
  fi
}

case "${1:-}" in
  workspace) shift; cmd_workspace "$@" ;;
  hub-area) shift; cmd_hub_area "$@" ;;
  project) shift; cmd_project "$@" ;;
  update) shift; cmd_update "$@" ;;
  *) usage ;;
esac
