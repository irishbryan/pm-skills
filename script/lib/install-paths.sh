# Shared by setup and uninstall. Paths are scoped to this checkout.
AMP_SKILLS_TARGET="$HOME/.config/agents/skills"
AMP_MANAGED_COMMENT="<!-- managed-by: pm-skills source=$REPO_DIR -->"

is_managed_amp_skill() {
  local dir="$1"
  [ ! -L "$dir" ] && [ ! -L "$dir/SKILL.md" ] && [ -f "$dir/SKILL.md" ] &&
    grep -Fxq "$AMP_MANAGED_COMMENT" "$dir/SKILL.md"
}

canonical_path() {
  local path="$1"
  if [ -d "$path" ]; then
    (cd "$path" && pwd -P)
  else
    (cd "$(dirname "$path")" && printf '%s/%s\n' "$(pwd -P)" "$(basename "$path")")
  fi
}

resolve_link_target() {
  local link_path="$1" raw_target="" combined_path=""
  raw_target="$(readlink "$link_path")" || return 1
  if [[ "$raw_target" = /* ]]; then
    if [ -e "$raw_target" ]; then
      canonical_path "$raw_target"
    else
      printf '%s\n' "$raw_target"
    fi
  else
    combined_path="$(cd "$(dirname "$link_path")" && pwd -P)/$raw_target"
    if [ -e "$combined_path" ]; then
      canonical_path "$combined_path"
    else
      printf '%s\n' "$combined_path"
    fi
  fi
}

is_owned_skill_target() {
  local path="$1" skill="$2"
  case "$path" in
    "$REPO_DIR/skills/$skill") return 0 ;;
    "$REPO_DIR/adapters/claude/skills/$skill") return 0 ;;
    "$REPO_DIR/plugins/pm-skills/skills/$skill") return 0 ;;
    "$REPO_DIR/adapters/codex/pm-skills/$skill") return 0 ;;
    *) return 1 ;;
  esac
}

is_owned_command_target() {
  local path="$1" filename="$2"
  [ "$path" = "$REPO_DIR/adapters/claude/commands/$filename" ]
}

is_legacy_repo_command_file() {
  local path="$1" base_name="" skill=""
  base_name="$(basename "$path")"

  if [ "$base_name" = "pm-skills.md" ]; then
    grep -Fq 'Browse the installed pm-skills commands.' "$path" ||
      grep -Fq 'Use the `pm-skills` skill for this request.' "$path" ||
      grep -Fq 'Route this request to one of these installed skills' "$path"
    return
  fi

  case "$base_name" in
    pm-skills:*.md|pm-skills-*.md)
      skill="${base_name#pm-skills?}"
      skill="${skill%.md}"
      grep -Fq "Use the installed \`pm-skills-$skill\` skill for this request." "$path" ||
        grep -Fq "Use the \`$skill\` workflow for this request." "$path"
      ;;
    *)
      return 1
      ;;
  esac
}

is_managed_command_file() {
  if [ -L "$1" ]; then
    is_owned_command_target "$(resolve_link_target "$1")" "$(basename "$1")"
    return
  fi
  if [ ! -f "$1" ]; then
    return 1
  fi

  if grep -Fxq "$MANAGED_COMMENT" "$1"; then
    return 0
  fi

  grep -Fxq "$LEGACY_MANAGED_COMMENT" "$1" && is_legacy_repo_command_file "$1"
}
