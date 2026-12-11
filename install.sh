#!/usr/bin/env bash
# Pasang semua skill di folder skills/ ke Antigravity.
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
src="$here/skills"

dest="$HOME/.gemini/config/skills"
force=0
list_only=0

usage() {
  cat <<'EOF'
Pemakaian: ./install.sh [opsi]

  (tanpa opsi)          pasang global ke ~/.gemini/config/skills
  --workspace [DIR]     pasang ke DIR/.agents/skills (DIR bawaan: folder saat ini)
  --dest PATH           pasang ke PATH
  --force               timpa skill yang sudah ada (bawaan: dilewati)
  --list                tampilkan daftar skill lalu keluar
  -h, --help            bantuan ini
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --workspace)
      ws="."
      if [ $# -gt 1 ] && [ "${2#-}" = "$2" ]; then ws="$2"; shift; fi
      dest="$ws/.agents/skills"
      ;;
    --dest)
      [ $# -gt 1 ] || { echo "--dest butuh PATH" >&2; exit 2; }
      dest="$2"; shift
      ;;
    --force) force=1 ;;
    --list)  list_only=1 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Opsi tidak dikenal: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

[ -d "$src" ] || { echo "Folder skills/ tidak ditemukan di $here" >&2; exit 1; }

if [ "$list_only" -eq 1 ]; then
  for d in "$src"/*/; do basename "$d"; done
  exit 0
fi

[ -n "$dest" ] || { echo "Tujuan kosong, dibatalkan." >&2; exit 1; }
mkdir -p "$dest"

installed=0; skipped=0
for d in "$src"/*/; do
  name="$(basename "$d")"
  [ -f "$d/SKILL.md" ] || continue
  target="$dest/$name"
  if [ -e "$target" ]; then
    if [ "$force" -eq 1 ]; then
      rm -rf -- "$target"
    else
      echo "lewati   $name (sudah ada, pakai --force untuk menimpa)"
      skipped=$((skipped + 1))
      continue
    fi
  fi
  cp -R "$d" "$target"
  echo "terpasang $name"
  installed=$((installed + 1))
done

echo
echo "Selesai: $installed terpasang, $skipped dilewati -> $dest"
echo "Di CLI Antigravity, jalankan /skills reload atau mulai percakapan baru."
