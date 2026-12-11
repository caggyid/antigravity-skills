# Sumber

Semua skill ditarik dengan `git clone --depth 1` pada **2026-12-11**. Commit di bawah adalah versi yang dipakai.

| Repo | Commit | Path asal di repo | Folder di sini |
|------|--------|-------------------|----------------|
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `14f133a35df6` | `skills/ponytail` | `skills/ponytail` |
| [dmmulroy/anti-slop](https://github.com/dmmulroy/anti-slop) | `63dbb09f7343` | `skills/install-anti-slop` | `skills/install-anti-slop` |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | `952435f63ace` | `skills/taste-skill` | `skills/taste-skill` |
| [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | `5a37a6329fba` | `skills/web-design-guidelines` | `skills/web-design-guidelines` |
| [blader/humanizer](https://github.com/blader/humanizer) | `a32f24407364` | `SKILL.md`, `LICENSE`, `agents/` (root repo) | `skills/humanizer` |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `de544d8daf3a` | `skills/productivity/grill-me`, `skills/productivity/grilling` | `skills/grill-me`, `skills/grilling` |
| [obra/superpowers](https://github.com/obra/superpowers) | `22f0b463e7a5` | `skills/<nama>` (12 folder) | `skills/<nama>` |
| [anthropics/skills](https://github.com/anthropics/skills) | `c82f95bc9d46` | `skills/webapp-testing` | `skills/webapp-testing` |
| [trailofbits/skills](https://github.com/trailofbits/skills) | `c8b882174a4a` | `plugins/<nama>/skills/<nama>` (5 folder) | `skills/<nama>` |
| [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `c5fea1e0b4f1` | `skills/caveman`, `skills/ultracave`, `skills/megacave` | `skills/<nama>` |

## Yang ikut dari Superpowers

`using-superpowers`, `brainstorming`, `writing-plans`, `executing-plans`, `test-driven-development`, `systematic-debugging`, `verification-before-completion`, `requesting-code-review`, `receiving-code-review`, ditambah dependensi `subagent-driven-development`, `using-git-worktrees`, `finishing-a-development-branch`.

## Yang ikut dari Trail of Bits

`audit-context-building`, `differential-review`, `entry-point-analyzer`, `sharp-edges`, `supply-chain-risk-auditor`.
Folder `agents/`, `commands/`, `workflows/` tingkat plugin (khusus Claude Code) disalin ke `claude-code-extras/<nama>/`.

## Memperbarui

Untuk memperbarui satu skill: clone repo sumbernya, salin folder skill terkait menimpa folder di `skills/`, lalu perbarui commit di tabel ini.
