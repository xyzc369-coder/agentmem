---
name: vega-c-drive-disk-audit-2026-12-05
description: "C: drive reclaim audit + executed cleanup (2026-12-05): C: was at 7% free (11.9/177.9 GB) -> now 27.5 GB free (15.5%) after a 15.6 GB accounts+SuperAnnotate cleanup with zero ATR recordings lost (removed byte-identical nested mirror copies + stale browser profiles, cache-only purge, live logins preserved). Tiered remaining plan - Tier A 22.6 GB, Tier B 26.8 GB, Tier C 16.6 GB; ATR recordings protected."
metadata:
  type: project
---

C: (177.9 GB, single NVMe) dropped to **7% free / 12.4 GB** on 2026-12-05. D: (297.9 GB) had 57.9 GB free. Full read-only audit produced
`C:\Users\xyzc\Documents\rest\disk-cleanup\C-drive-reclaim-report-2026-12-05.html` (house dark-card HTML) plus
`TierA-safe-cleanup.ps1` (dry-run by default, `-Apply` / `-Apply -Admin` / `-IncludeTemp`).

## Cleanup executed 2026-12-05 (accounts + SuperAnnotate, at Dusan's request — "I want to record")

C: went **11.87 GB → 27.51 GB free (7.0% → 15.5%), +15.64 GB reclaimed**, with **zero ATR recordings lost**.
Staged, verified, logged to `Documents\rest\disk-cleanup\stage1-accounts.log`, `stage2-atr.log`, `stage3-caches.log`.

| Stage | Action | Freed |
|---|---|---|
| 1 | `C:\temp\chrome-profile-copy` + `chrome-debug` (1,725) · `Documents\Account_Cleanup_Backup_2026-12-04` (1,309) · `Archive_Personal_Backup\Chrome_Removed_Profiles` + `Edge_Default` (2,574) · `chrome-debug-profile` + `ChromeDebug` + `AppData\Local\ChromeDevSession` (3,332) | 8,939 MB |
| 2 | **ATR nested mirror copies**: removed `<recording-id>\<recording-id>\` inside 34 of 41 recordings — every pair **byte-identical by SHA-256** (incl. the 2,167,205,373-byte `2f3f8961` segment pair, hashes `E18AE6F7…E370E` both sides) | 4,620 MB |
| 3 | cache-only purge: Chrome Profile 1 (1,317) + Profile 11 (635) + Edge (19) + ATR Electron caches (249) | 2,222 MB |

**Verification:** all 41 recordings kept `task.json` + `events.jsonl` (0 incomplete); `/api/recordings` still returns
`not_uploaded_recordings: 41` + `uploaded_recordings: 41`; `/api/fullvideo/<id>` still serves every live item
(00031 `b5ede5a2` → 1 segment, 00034 `14cf46e4` → 2, 00035 `5e781cdd` → 3, 00047 `4918f95a` → 2, 00277 `603a2e6d` → 4, 00039 `f3769370` → 2).
Chrome and the ATR recorder were closed for the cache purge and **relaunched** (Chrome on `--profile-directory="Profile 1"`).

**Preserved on purpose:** every ATR recording (folder 11.46 → 6.56 GB), `runtime\logs\runtime.log` (25 MB evidence for the 00034/00035 objection),
`Documents\rest\ATR-backups` + `ATR-repair-backups` + `v7_media`, the ATR app itself, and both live Chrome profiles with
`Login Data` / `Network\Cookies` / `IndexedDB` / `Local Storage` / `Preferences` intact (re-checked after the purge).

**Account-layout facts worth keeping:**
- The live SuperAnnotate session is in `AppData\Local\Google\Chrome\User Data\Profile 1` (the running Chrome is launched with
  `--profile-directory="Profile 1"`). `Profile 11` is a second live account (also has `app.superannotate.com` IndexedDB) — likely the mock
  `xyzc369@gmail.com` account. **Never delete either.**
- `C:\temp` sits at the drive root and is easy to miss in a `C:\Users\xyzc` scan — it held a 1.66 GB stale Chrome profile copy.
- The ATR's nested `<rid>\<rid>\` mirror is a full duplicate of the recording root (same file names and sizes); the outer copy is the live one.
  Removing the mirror frees 42% of the ATR folder with no content loss.

## The numbers (audit, before the cleanup)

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
