---
name: vega-c-drive-disk-audit-2026-12-05
description: "C: drive reclaim audit (2026-12-05): C: was at 7% free (12.4/177.9 GB). Tiered reclaim plan - Tier A safe caches 22.6 GB, Tier B uninstalls 26.8 GB, Tier C personal data 16.6 GB; ATR recordings 11.9 GB protected. Report + dry-run-verified cleanup script."
metadata:
  type: project
---

C: (177.9 GB, single NVMe) dropped to **7% free / 12.4 GB** on 2026-12-05. D: (297.9 GB) had 57.9 GB free. Full read-only audit produced
`C:\Users\xyzc\Documents\rest\disk-cleanup\C-drive-reclaim-report-2026-12-05.html` (house dark-card HTML) plus
`TierA-safe-cleanup.ps1` (dry-run by default, `-Apply` / `-Apply -Admin` / `-IncludeTemp`).

## The numbers

- **Tier A — safe (caches, installers, stale build output): 18,432 MB without admin, 23,140 MB with admin (22.6 GB).**
  Chrome on-device AI model 4,072 · chrome-debug-profile 2,440 + ChromeDebug 562 + ChromeDevSession 330 · PCManager `WslClaw\ext4.vhdx` 2,911 (WSL distro `PCMClawUbuntu`) ·
  Rust `src-tauri\target` 2,212 · AOMEI `AomeiBoot.wim` 871 + `ampe.iso` 929 · LM Studio stale backends 1,521 + bundled 2.67.0 591 · hermes installs 858 + cache 299 ·
  Google crx caches 886 · EA anti-cheat installer + duplicate cache 629 · codex release 0.173.0 562 · agy `.old`+`.bak` 480 · npm staging 398 · npm cache 334 · pip cache 181 ·
  opencode scratch 114 + old service installer 248 · Epic launcher setup 213 · WinGet Krita installer 158 · CrashDumps 77 · WebCache 40 · D3DSCache 1.5 · Windows Logs 101.
- **Tier B — uninstall candidates ≈26.8 GB:** LM Studio+Bionic+`.lmstudio` 7,417 · LLVM 3,054 · Steam/Combat Master 5,595 · Windows SDK+Build Tools ≈2,513 ·
  MySQL Server+Workbench 1,705 · AOMEI+4DDiG 1,358 · DeepSeek Harness 1,077 · Edge/EdgeCore/WebView2 4,285 (**keep**).
- **Tier C — personal data / dev envs ≈16.6 GB:** `Archive_Personal_Backup` 3,000 · `Account_Cleanup_Backup_2026-12-04` 1,309 · ComfyUI 2,342 · hermes tools+agent 2,643 ·
  `.rustup`+`.cargo` 2,395 · aura 1,797 · vfluid-screensaver 1,032 · openjev-curator 878 · agent state dirs 589 · Task-68 desktop backup 218 · Desktop/Videos/Downloads 354.
- **Protected — ATR recordings 11.9 GB, not touched:** `AppData\Roaming\Agent Trace Recorder\runtime\Recordings` 11,458 MB (41 recordings) + `runtime\logs` 25 MB +
  `Documents\rest\ATR-backups` 182 + `ATR-repair-backups` 53 + `Altair-Batch4-prep\v7_media` 139. Every candidate folder was scanned for
  `html.jsonl` / `events.jsonl` / `step_annotations.json` before being listed as deletable — 0 hits outside the ATR paths.

## Things that look big but are not C: wins

- **Fortnite 35.4 GB is on D: (`D:\frt\Fortnite`)** — the registry uninstall entry points there; C: only holds the launcher (~700 MB).
- `C:\Users\All Users` (5,699 MB) is a junction to `ProgramData` — double-counts in naive scans.
- No `hiberfil.sys` (hibernation off). Recycle Bin empty (0 MB). `C:\Users\mirya`, `muse-sbx-r1`, `muse-sbx-u1` are empty shells.
- Do not hand-delete `C:\Windows\Installer` (2,048 MB) or `C:\ProgramData\Package Cache` (1,246 MB). `pagefile.sys` (5,632 MB) can only be **relocated to D:**.
- `DISM /AnalyzeComponentStore` needs an elevated shell (Error: 740) — WinSxS reclaimable amount still unmeasured.

## ATR duplication finding (not acted on)

Inside `runtime\Recordings`, **4,819 MB (42%) is a nested duplicate copy**: each recording stores segments twice, as `<rid>\…` and again as
`<rid>\<rid>\…` (e.g. `2f3f8961\2f3f8961\segments\segment-0002\html.jsonl` and `2f3f8961\segments\segment-0002\html.jsonl`, byte-identical at 2,067 MB each).
Real 4.7 GB redundancy, but left untouched — the recorder may depend on that layout and these back live SuperAnnotate items.

## PowerShell trap worth remembering

`$admin` (a per-row field) and `$Admin` (a `[switch]` parameter) are **the same variable** — PowerShell is case-insensitive, and assigning `'SPECIAL'` to a
`[switch]`-typed variable coerces it to a SwitchParameter, silently killing the marker. The first draft of the cleanup script therefore fell through to the generic
branch and the dry run showed it would have deleted the **entire `deepseek-harness` source tree** instead of just `src-tauri\target`. Caught by dry-running first.
Rules that followed: distinct variable names per role, a dedicated `mode` column instead of overloading a flag field, and a hard assertion
("path must end in `\src-tauri\target` and must not equal the search root") before any recursive delete.

Related: [[vega-00031-atr-repair]], [[vega-superannotate-visible-false-positive]], [[vega-pilot-handoff-for-agents]].
