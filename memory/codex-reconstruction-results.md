---
name: codex-reconstruction-results
description: "Codex's independent ATR sweep and trace reconstructions for the 2026-12-02 triage"
metadata:
  type: project
---

On 2026-12-02, Codex deduplicated 81 ATR API rows to 42 recording IDs and produced `C:\Users\xyzc\Documents\rest\Altair-Batch4-prep\CODEX_verdicts.md` with triage classifications and eight reconstruction lines. Aura's parallel-pass files remained unopened under Dusan's blind-protocol instruction, so no cross-agent diff was produced. This is comparison material; Dusan retains final judgment.

AHT timing check for `abfb382c-8cc5-4e87-a472-42221539701b`: task.json start/stop timestamps span 18:45:21, but the last raw/reduced event is around +1:27:11, leaving about 17:18:10 with no captured input. Treat that duration as recorder-on wall time, not active handling time; event span is an upper bound, not exact AHT.
