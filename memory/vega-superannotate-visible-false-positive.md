---
name: vega-superannotate-visible-false-positive
description: "Root cause of the 'SuperAnnotate is visible in the capture' must-fix on items 00034/00035: the ATR recorder's own taskbar button carries app id ai.superannotate.agenttracerecorder, so the Auto QA matcher flags every recording. Proven via runtime.log, frame OCR and full-bundle scans. Do not re-record; file an objection."
metadata:
  type: project
---

The Auto QA must-fix **"SuperAnnotate is visible in the capture"** on `P_Altair_Batch3_00034` (item `208607990`) and `P_Altair_Batch3_00035` (item `208607991`) is a **tooling false positive**, and the cause is now **proven, not hypothesized**.

## Root cause

The Agent Trace Recorder sets its own Windows ApplicationUserModelID to **`ai.superannotate.agenttracerecorder`** (`resources/app.asar`: `setAppUserModelId("ai.superannotate.agenttracerecorder")`). The vendor string is embedded in the tool's own app id, and the recorder's own taskbar button sits in the Windows shell accessibility tree for the whole recording. The ATR backend sampler logs it verbatim:

```
core.a11y._windows:get_active_element_state - Element: ControlType: ButtonControl
| ClassName: Taskbar.TaskListButtonAutomationPeer
| AutomationId: Appid: ai.superannotate.agenttracerecorder
| Name: Agent Trace Recorder - 1 running window pinned
```

`C:\Users\xyzc\AppData\Roaming\Agent Trace Recorder\runtime\logs\runtime.log` (23.4 MB, normally locked — read with `FileShare.ReadWrite`) contains **13** such samples between 2026-11-23 10:46 and 2026-11-30 15:30, including 2026-11-23 14:27:08 (00034's window) and 2026-11-23 19:25:56.093 (inside 00035 segment 3, which ended 19:25:58). Distinct app ids in that log: `Microsoft.Windows.Explorer` (55), `Chrome.UserData.Profile1` (25), `ai.superannotate.agenttracerecorder` (13).

**Why 00034 says "explorer"** while 00035 says "agent-trace-recorder": the element carrying the string is a taskbar button, and the Windows taskbar is hosted by the shell process `explorer.exe`, so the matcher attributes the sample to explorer. QA's own wording confirms the mechanism — it looks for SuperAnnotate "in browser or accessibility text (tab titles, UI names, or superannotate.com)".

## Evidence that nothing SuperAnnotate is in the captures

- **Frame extraction + OCR** (`Windows.Media.Ocr`, en-US; harness `C:\Users\xyzc\AppData\Local\Temp\opencode\ocr.ps1`): 00034 segment 1 at 0/0.2/0.5/1/2/3 s + taskbar crop + top-strip crop, and 00035 segment 3 at 225/237/239/242/254 s + crops → **0 occurrences of "superannotate"** in every frame. Visually: 00034 frame 0 is the **Agent Trace Recorder UI itself** (Recording ID `14cf46e4-…`, v0000 Draft, Full video upload), then File Explorer; 00035 frames are **Notepad** with the article JSON.
- **Local copies match the bundles**: `ATR-backups\14cf46e4-…-v3\segment-0001.mp4` = 105.56 s vs bundle `measured_duration_seconds` 105.559; `ATR-repair-backups\5e781cdd-…-before-qa-label-fix\segment3-original.mp4` = 266.48 s vs 266.477.
- **Streaming scan of every file of every type in both bundles** → 0 hits for "superannotate", "SuperAnnotate | Complete Infrastructure", "superannotate.com", "app.superannotate", "Milosavljevic". Only Chrome titles captured: Google Sheets + Gmail pages. Only user path `C:\Users\xyzc`; no `AppData\Roaming\SuperAnnotate` exists on the machine.
- Frame exhibits archived at `Documents\rest\ATR-repair-backups\14cf46e4-331a-4e9d-b0a6-9fce1754320d-qa-objection\frame-exhibits\` (8 PNGs: 00034 t=0/0.2/1 s + taskbar crop, 00035 t=225/237/254 s + taskbar crop).

## Decision (2026-12-04)

**Do NOT blind-resubmit 00034 or 00035.** Both were already submitted today and auto-returned (00035 run 14:23:23 UTC, 00034 run 14:24:04 UTC) with the recorder false positive as the *only* must-fix. Re-submitting without a fix burns one of the 4 remaining submissions and re-triggers the same finding. The requested fix ("close SuperAnnotate … then re-record") **cannot work** — the recorder must run to record, and its taskbar button is always in the shell a11y tree.

Instead: **object and ask for a human-QA waiver plus a matcher whitelist for `ai.superannotate.agenttracerecorder`.**

- **00035** — formal objection already on file (1 thread, 2980 chars).
- **00034** — objection posted 2026-12-04 as **two** comments (the composer caps at `maxlength=3000`): part 1 = 1892 chars (root cause + why "explorer"), part 2 = 2761 chars (OCR proof, bundle scan, why the fix cannot work, requested whitelist, other findings). Verified 2/2 after a full reload. Full 4472-char version + the two split parts kept at `Documents\rest\ATR-repair-backups\14cf46e4-331a-4e9d-b0a6-9fce1754320d-qa-objection\`.

Both items show "**4 more submissions left**"; Auto QA returns do **not** decrement that counter — only a manual QA return does.

## Do NOT confuse this with the "Assigned annotator name is visible" finding (00031)

The two "visibility" must-fixes look alike but are opposite in nature:

- **"SuperAnnotate is visible in the capture"** (00034, 00035) = **tooling false positive**, caused by the recorder's own app id `ai.superannotate.agenttracerecorder` sitting in the Windows shell a11y tree. Re-recording can never clear it, because the recorder must be running to record. → **Objection + whitelist request, never re-record.**
- **"Assigned annotator name is visible"** (00031) = **TRUE positive**. A full-bundle *text* scan returns 0 hits for "Dusan"/"Milosav"/"Milosavljevic", but the name is rendered as **pixels**: an Explorer window on `C:\Users\xyzc\Downloads` showed `Dusan_Milosavljevic_Resume.pdf` and `Dusan Milosavljevic - Time on projects….png` at t=2404/2407/2419 s of segment 1. → **Re-record is the only fix.**

**Method lesson:** for any "X is visible in the capture" finding, a bundle text scan is necessary but **not sufficient**. Always pull the exact frames the QA cites (from the uploaded video via `http://127.0.0.1:5328/api/fullvideo/<recording_id>` → signed S3 URL → ffmpeg `-ss <t> -frames:v 1`) and OCR them. That is what separated the two findings.

## Editor mechanics learned (for the next objection)

- The comment composer selector is **`sa-editor-textarea[data-qa-id="comment-input"] textarea`** — the `data-qa-id` is on the `sa-editor-textarea` wrapper, **not** on the inner `<textarea>`. `textarea[data-qa-id="comment-input"]` matches nothing.
- To open a composer on an item with **no existing thread**: click `[data-qa-id="commentSlot"]` in the left panel (this is comment *mode*), then click the **label** of the field you want to anchor to, e.g. `.fb-item.commentable:has(label:text-is("Task Description")) label`. A floating `.comment-context-menu-container` overlay then appears with the textarea and a `[data-qa-id="comment-submit"]` button (disabled until text is present).
- **The overlay closes between separate `execute` calls.** Do navigate → comment mode → anchor click → `wait_for` the textarea → `browse.fill` → verify length → click submit **all inside one `execute` script**, or the composer will be gone by the time you fill it.
- `browse.fill` takes **`value`**, not `text` (using `text` errors with "give each field exactly one of value or checked").
- Posting fires `POST https://assets-api.superannotate.com/api/v1/annotations/uploaditems` (multipart) plus Mixpanel telemetry; the comment then appears in the right panel as `[data-qa-id="comment-message"]`.
- To read comments back: `[data-qa-id="editor-comments-panel"]` → `.comment-message` elements. The panel may be `collapsed`; expand it with `[data-qa-id="right-panel-toggle"]` (the class on the sn-icon is `collapse-toggle-icon collapsed`). On an item that already has a thread the panel shows only the **root** message plus a `span.comment-replies-count`; the replies themselves are not in the panel text. A **real mouse click on `.comment-container`** opens the `.comment-context-menu-container` overlay whose `innerText` holds the full reply chain — read replies from there, and use its plain `sa-editor-textarea textarea` as the composer. The reply counter increments on success (00031: 5 → 6) and survives a reload, which is the quick positive check.

Related: [[vega-task34-atr-repair]], [[vega-task35-rework]], [[vega-00031-atr-repair]], [[vega-pilot-handoff-for-agents]].
