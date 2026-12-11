<p align="center">
  <img src="assets/banner.jpg" alt="Antigravity Skills Pack: 10 Essential Skills, 28 Skill Folders" width="100%">
</p>

<p align="center">
  <img src="assets/skills-row.jpg" alt="Ponytail, Anti-Slop, Taste-Skill, Web Design Guidelines, Humanizer, Grill Me, Superpowers, Webapp Testing, Trail of Bits, Caveman" width="100%">
</p>

<p align="center">
  <img src="assets/badges.jpg" alt="10 Skills, 28 Folders, CaggyID, Open Source, MIT License, Apache 2.0, CC BY-SA 4.0" width="100%">
</p>

# Antigravity Skills Pack

Kumpulan **10 skill wajib Antigravity** dalam satu repo, siap dipasang atau di-push ke GitHub.
Total **28 folder skill**: 22 yang diminta + 6 dependensi yang dipanggil oleh skill-skill tersebut (lihat bawah).

Isi skill **disalin apa adanya dari upstream tanpa diedit**. Commit sumber tiap repo ada di [SOURCES.md](SOURCES.md).

## Isi

| # | Skill | Folder di `skills/` | Sumber | Lisensi |
|---|-------|---------------------|--------|---------|
| 1 | Ponytail | `ponytail` | DietrichGebert/ponytail | MIT |
| 2 | Anti-Slop | `install-anti-slop` | dmmulroy/anti-slop | MIT |
| 3 | Taste-Skill | `taste-skill` (nama skill: `design-taste-frontend`) | Leonxlnx/taste-skill | MIT |
| 4 | Web Design Guidelines | `web-design-guidelines` | vercel-labs/agent-skills | MIT (menurut README upstream) |
| 5 | Humanizer | `humanizer` | blader/humanizer | MIT |
| 6 | Grill Me | `grill-me` (+ `grilling`) | mattpocock/skills | MIT |
| 7 | Superpowers | `using-superpowers`, `brainstorming`, `writing-plans`, `executing-plans`, `test-driven-development`, `systematic-debugging`, `verification-before-completion`, `requesting-code-review`, `receiving-code-review` (+ 3 dependensi) | obra/superpowers | MIT |
| 8 | Webapp Testing | `webapp-testing` | anthropics/skills | Apache-2.0 |
| 9 | Trail of Bits | `audit-context-building`, `differential-review`, `entry-point-analyzer`, `sharp-edges`, `supply-chain-risk-auditor` | trailofbits/skills | **CC BY-SA 4.0** |
| 10 | Caveman | `caveman` (+ `ultracave`, `megacave`) | JuliusBrussee/caveman | Apache-2.0 |

### Dependensi tambahan (6 folder)

Ikut disertakan karena skill yang diminta memanggilnya. Tanpa ini ada referensi yang putus:

| Folder | Dibutuhkan oleh | Alasan |
|--------|-----------------|--------|
| `grilling` | `grill-me` | `grill-me` upstream hanya stub satu baris yang memanggil `grilling`; isi interview-nya ada di sana |
| `subagent-driven-development` | `writing-plans`, `executing-plans` | ditandai REQUIRED SUB-SKILL |
| `using-git-worktrees` | `writing-plans`, `executing-plans` | dipanggil untuk isolasi worktree |
| `finishing-a-development-branch` | `executing-plans` | langkah penutup alur eksekusi |
| `ultracave`, `megacave` | `caveman` | `/caveman ultra` dan `/caveman wenyan` mengarah ke dua skill ini |

Kalau tidak mau dependensi ini, hapus foldernya dari `skills/`.

## Cara pasang

Lokasi folder di bawah diambil dari [dokumentasi resmi Antigravity](https://antigravity.google/docs/skills).

### A. Sebagai plugin (CLI `agy`)

Setelah repo ini di-push ke GitHub:

```bash
agy plugin install https://github.com/<USERNAME>/<NAMA-REPO>
```

Repo ini punya `.antigravity-plugin/plugin.json`, dan folder `skills/` terdeteksi otomatis.
Di CLI, tiap skill otomatis menjadi slash command (mis. `/ponytail`). Jalankan `/skills reload` atau mulai percakapan baru setelah memasang.

### B. Pakai skrip `install.sh` (macOS / Linux / Git Bash)

```bash
./install.sh                    # global: ~/.gemini/config/skills
./install.sh --workspace .      # proyek: ./.agents/skills
./install.sh --dest /path/ke/folder
./install.sh --force            # timpa skill yang sudah ada
./install.sh --list             # lihat daftar skill saja
```

Tanpa `--force`, skill yang sudah ada dilewati, tidak ditimpa.

### C. Manual

```bash
# macOS / Linux
mkdir -p ~/.gemini/config/skills && cp -R skills/* ~/.gemini/config/skills/
```

```powershell
# Windows PowerShell
New-Item -ItemType Directory -Force "$HOME\.gemini\config\skills" | Out-Null
Copy-Item -Recurse -Force .\skills\* "$HOME\.gemini\config\skills\"
```

Untuk satu proyek saja, salin ke `<proyek>/.agents/skills/` (`.agent/skills/` versi lama masih didukung).

## Catatan kompatibilitas

- **taste-skill**: foldernya `taste-skill`, tetapi nama skill di frontmatter `design-taste-frontend`, jadi dipanggil sebagai `/design-taste-frontend`. Ukurannya ±40 MB karena berisi aset foto/komponen; semuanya dipakai skill-nya.
- **Superpowers**: hook auto-aktif milik plugin aslinya tidak ikut. Skill `using-superpowers` dimuat lewat deskripsinya. Pemetaan tool ke Antigravity ada di `skills/using-superpowers/references/antigravity-tools.md`.
- **Ponytail dan Caveman**: tanpa lifecycle hook, level/mode tidak tersimpan antar sesi. Upstream sudah menyiapkan perilaku untuk host tanpa hook.
- **grill-me**: teks upstream menulis "Call the Skill tool with grilling". Itu istilah Claude Code; di Antigravity agent cukup memuat skill `grilling`.
- **audit-context-building** (Trail of Bits): mendelegasikan kerja ke Workflow dan subagent khusus Claude Code. File agent/workflow-nya ada di `claude-code-extras/` (disalin tanpa diubah), tetapi tidak jalan otomatis di Antigravity.
- **supply-chain-risk-auditor**: berisi skrip Python (`pyproject.toml`, `uv.lock`), jadi butuh Python dan dependensinya terpasang.

Repo ini **belum diuji langsung di Antigravity**. Yang sudah dicek: frontmatter ke-28 `SKILL.md` valid (ada `description`), `webapp-testing/scripts/with_server.py` berjalan, dan `install.sh` diuji di Linux.

## Aset gambar

Folder `assets/` berisi gambar untuk README ini: `banner.jpg`, `skills-row.jpg`, `badges.jpg`, dan `logo.jpg` (logo bisa dipakai ulang untuk avatar repo atau social preview).

## Lisensi

Tidak ada satu lisensi untuk seluruh repo. **Setiap skill tetap memakai lisensi aslinya** (salinan di folder `licenses/` dan rincian di [NOTICE.md](NOTICE.md)).

Skill Trail of Bits berlisensi **CC BY-SA 4.0** (wajib atribusi dan berbagi-serupa). Salinan `LICENSE`-nya ada di tiap folder skill terkait; jangan dihapus.

File buatan kompilasi ini (`README.md`, `NOTICE.md`, `SOURCES.md`, `install.sh`, `.antigravity-plugin/plugin.json`) bebas Anda beri lisensi sendiri.
