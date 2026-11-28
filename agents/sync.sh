#!/usr/bin/env bash
set -euo pipefail

agents_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
skills_dir="${agents_dir}/skills"
codex_dir="${HOME}/.codex"
target_skills_dir="${codex_dir}/skills"

mkdir -p "${target_skills_dir}"

# Symlink repo skills into ~/.codex/skills (read natively by both Codex and Cursor).
find "${skills_dir}" -mindepth 1 -maxdepth 1 -type d | sort | while IFS= read -r skill_dir; do
  skill_name="$(basename "${skill_dir}")"

  if [[ ! -f "${skill_dir}/SKILL.md" ]]; then
    printf 'Skipping %s: missing SKILL.md\n' "${skill_name}" >&2
    continue
  fi

  ln -sfn "${skill_dir}" "${target_skills_dir}/${skill_name}"
  printf '%s -> %s\n' "${target_skills_dir}/${skill_name}" "${skill_dir}"
done

# Assemble ~/.codex/AGENTS.md from shared dotfiles AGENTS.md + optional machine-local overrides.
{
  cat "${agents_dir}/AGENTS.md"
  if [[ -f "${codex_dir}/AGENTS.local.md" ]]; then
    printf '\n'
    cat "${codex_dir}/AGENTS.local.md"
  fi
} > "${codex_dir}/AGENTS.md"
printf 'Wrote %s\n' "${codex_dir}/AGENTS.md"
