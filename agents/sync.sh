#!/usr/bin/env bash
set -euo pipefail

agents_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skills_dir="${agents_dir}/skills"
codex_dir="${HOME}/.codex"
target_skills_dirs=(
  "${codex_dir}/skills"
  "${HOME}/.claude/skills"
  "${HOME}/.gemini/config/skills"
)

for target_skills_dir in "${target_skills_dirs[@]}"; do
  mkdir -p "${target_skills_dir}"
done

# Symlink repo skills into Codex/Cursor, Claude Code, and Antigravity (agy).
find "${skills_dir}" -mindepth 1 -maxdepth 1 -type d | sort | while IFS= read -r skill_dir; do
  skill_name="$(basename "${skill_dir}")"

  if [[ ! -f "${skill_dir}/SKILL.md" ]]; then
    printf 'Skipping %s: missing SKILL.md\n' "${skill_name}" >&2
    continue
  fi

  for target_skills_dir in "${target_skills_dirs[@]}"; do
    ln -sfn "${skill_dir}" "${target_skills_dir}/${skill_name}"
    printf '%s -> %s\n' "${target_skills_dir}/${skill_name}" "${skill_dir}"
  done
done

# Assemble global instruction files from shared dotfiles AGENTS.md + optional machine-local overrides.
target_instruction_files=(
  "${codex_dir}/AGENTS.md"
  "${HOME}/.claude/CLAUDE.md"
  "${HOME}/.gemini/config/AGENTS.md"
)

agents_content="$(cat "${agents_dir}/AGENTS.md")"
if [[ -f "${codex_dir}/AGENTS.local.md" ]]; then
  agents_content+=$'\n\n'"$(cat "${codex_dir}/AGENTS.local.md")"
fi

for target_file in "${target_instruction_files[@]}"; do
  mkdir -p "$(dirname "${target_file}")"
  printf '%s\n' "${agents_content}" > "${target_file}"
  printf 'Wrote %s\n' "${target_file}"
done
