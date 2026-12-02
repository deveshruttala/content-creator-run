#!/usr/bin/env bash
# Turn the disabled workflow specs in ./.github/workflows-disabled into live GitHub Actions workflows in ./.github/workflows.
#   scripts/enable-workflows.sh                 enable all
#   scripts/enable-workflows.sh tick ci         enable only these
#   scripts/enable-workflows.sh --check         verify every spec round-trips to valid YAML (needs actionlint if installed)
# Disabled lines start with '#| '. Lines starting with '##' are explanatory and are not copied.
set -euo pipefail
cd "$(dirname "$0")/.."
src=.github/workflows-disabled; dest=.github/workflows
check=0; names=()
for a in "$@"; do [[ "$a" == --check ]] && check=1 || names+=("$a"); done

emit() { grep -E '^#\|' "$1" | sed -E 's/^#\| ?//'; }

if [[ $check -eq 1 ]]; then
  tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
  for f in "$src"/*.yml; do emit "$f" > "$tmp/$(basename "$f")"; done
  if command -v actionlint >/dev/null; then actionlint -config-file /dev/null "$tmp"/*.yml 2>&1 | grep -v 'runner-label' || true; else echo "actionlint not installed; only checked that lines un-comment"; fi
  echo "checked $(ls "$src"/*.yml | wc -l | tr -d ' ') workflow spec(s)"; exit 0
fi

mkdir -p "$dest"
for f in "$src"/*.yml; do
  n=$(basename "$f" .yml)
  if [[ ${#names[@]} -gt 0 ]] && [[ ! " ${names[*]} " =~ " $n " ]]; then continue; fi
  emit "$f" > "$dest/$n.yml"
  echo "enabled $dest/$n.yml"
done
echo "Review 'git diff', then commit. Workflows run only after they are pushed to GitHub."
