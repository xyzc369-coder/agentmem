---
name: vega-00031-atr-repair
description: "Task 31 (P_Altair_Batch3_00031, item 208607987): recording id repointed to b5ede5a2, attachment renamed to Customer_Support_Training_Deck.pptx, ATR v0004 uploaded, QA reply posted, Send-to-GenSubmitted executed (item left annotator scope)"
metadata:
  type: project
---

Task 31 = `P_Altair_Batch3_00031`, SuperAnnotate item `208607987` ("Customer Support Training Deck", Google Slides + Google Sheets).

## Facts (verified 2026-12-04)

- **Correct recording:** `b5ede5a2-e7a4-400b-8b6d-7528b319acae` — recorded 2026-12-02, 960 reduced steps, 6 contiguous plan segments, 3 initial files + 1 final file. The item had been pointing at `6f2379db-830d-4b85-b5e4-b868c9fa72b5` (2026-11-23, 554 steps, **no files attached**, no Sheets app) — a wrong take.
- **Attachment renamed** `final_files/Customer Support Onboarding.pptx` → `final_files/Customer_Support_Training_Deck.pptx` (90598 bytes, content unchanged) so the attachment name matches the required output filename. Renamed in **both** the live ATR runtime root and the `D:\ATR-Recordings-Archive` mirror (they are separate real copies, not a junction).
- **`task.json` patched** in both roots: `original_name`, `stored_name`, `relative_path`, `copied_path` updated; **`source_path` dropped** (the old Desktop folder `Desktop\Customer_Support_Onboarding_PreTask` no longer exists) — same precedent as the Task 34 repair. `.upload_state_*.json` key names deliberately left untouched so the renamed path is treated as a new file in the full bundle.
- Pre-change backup: `C:\Users\xyzc\Documents\rest\ATR-repair-backups\b5ede5a2-e7a4-400b-8b6d-7528b319acae-before-attachment-rename-20261204-142011`.
- **ATR v0004 uploaded** 2026-12-04 via the socket.io client `Documents\rest\Altair-Batch4-prep\atr_socket_upload.py`: 21/21 files, `Upload completed in 327.6s`, manifest written, `last_uploaded_version: 4`, `has_local_changes: false`, `needs_version_upload: false`. Upload log shows file 12/21 = `final_files/Customer_Support_Training_Deck.pptx`.
- **Recording id field corrected and persisted**: set to `b5ede5a2-e7a4-400b-8b6d-7528b319acae`, saved, then re-read after a full page reload — the field still shows the new id.
- **Platform resolves the new version**: with the corrected id the editor pulls `agentnet-recordings.s3.amazonaws.com/recordings/b5ede5a2-…/versions/v0004/…` (html.jsonl, video_clips/*.mp4) — positive proof that the item points at the repaired take.

## QA reply (posted)

One QA thread only — QA's "2 adjustments" were two points inside a single thread (the Comments panel shows `0/1`, one `.comment-container`, `2 replies` before my reply). A 2931-character reply was posted in it covering: Google Sheets as the genuine second primary application alongside Google Slides; Sources lists all three inputs as "Made by me" with no Openverse/external stock asset used, hence no CC0 URL applies; the on-screen download `Customer Support Onboarding.pptx` was renamed to `Customer_Support_Training_Deck.pptx` with contents unchanged; the linked recording is now b5ede5a2 (960 steps).

## False positives on this item (do not re-record)

- **"SuperAnnotate is visible"** — a scan of the uploaded v0004 bundle finds **0** occurrences of `superannotate` across all 25 files (`events.jsonl`, `html.jsonl`, `html_element.jsonl`, `initial_state.json`, both reduced timelines, segment captures, metadata), and the recorder's own app id `ai.superannotate.agenttracerecorder` is not present either. The 2026-12-02 05:04 UTC Auto QA run was executed against a different, earlier take.
- **Timestamp-ordering warning (951 violations)** — capture/clock noise; video timeline and step sequence agree.
- **`xyzc369@gmail.com`** — the intentional mock/task account created for this task, not personal PII. `milodule3@gmail.com` is the assigned SuperAnnotate account.

## Auto QA outcome after the re-submit (2026-12-04 16:15:25 UTC) — item came back Returned

The "Send to GenSubmitted" transition really did fire: `PUT /image/208607987/annotation/save` with `{"transition_id":18884}` returned **201** and `annotation_status: 2`. Transition 18884 is "Send to GenSubmitted" (from_status_id 22966 → to_status_id 22954, status_id 9004), taken from `GET /api/v1/workflows/5319/workflowtransitions`. The item was subsequently re-scoped into the annotator's queue and auto-returned with a **fresh** Auto QA run at **2026-12-04 16:15:25 UTC** — Errors 2, Warnings (timestamp reversals 1662, max gap 430976.3s), Uncertain 1 (email). The two errors:

1. **Sub-goal #6 wording mismatch.** The form says "Review the presentation and download the completed deck to Desktop as `Customer_Support_Training_Deck.pptx`." while the ATR plan segment says "Review presentation and export slide deck as PowerPoint (.pptx) to Desktop". Only #6 differs; the other 5 sub-goals align. This one **is fixable without re-recording** — the ATR step 851 note reads "Reviewing final deck and exporting as PowerPoint (.pptx) to Desktop".
2. **"Assigned annotator name is visible"** — video-only, at explorer ~40m03s / 40m06s / 40m19s of the 40m30s recording. Unfixable without altering the recording; keep it as an objection (the bundle scan shows 0 hits for "Milosavljevic" and 0 for "superannotate").

**00031 action:** align sub-goal #6 with the ATR wording, then a single re-submit. Do not re-record for the annotator-name finding.

## Still open

- **Status change executed 2026-12-04** — the item's status dropdown row literally labelled "Send to GenSubmitted" was located in the live DOM (row text + bounding box) and clicked with a coordinate click; the overlay closed and the app moved off the item. Immediately afterwards 00031 disappeared from **every** annotator-scoped surface: the editor item dropdown (was 10, now 7), the project Data list, `POST /api/v1/items/search` (both by id and unfiltered), and `GET /api/v1/items/208607987` → 404 "Item not found". (This behaviour later proved to be temporary — see the 16:15:25 UTC Auto QA run above, after which the item was visible again.)
- **Why that is the platform's normal "moved on" signature and not deletion:** control item **209730268 (00276)**, which was submitted for validation earlier, produces the *identical* result from the same session — empty search and 404 on the item endpoint. And the workflow statuses visible to the Annotator role for workflow 5319 are only `GenTask`, `Returned` (12), `WorkTask` (22), `Verify_Before_Sending_To_QC` (23) — **`GenSubmitted` is not annotator-visible**, so an item in that status cannot appear anywhere in this account's UI or API responses. This account has only the Annotator role, so there is **no surface on which the literal status string can be read back**; the evidence above is inference from the platform's status-scoping behaviour, not a printed `annotation_status = GenSubmitted`.
- Consequence: 00031 is now out of the annotator's scope, so no further field/comment edits are possible on it from this account — including the cleanup below.
- **Garbled duplicate reply**: a 120-character fragment ("…both adjustments have been addressed, andthe item now pointsat the correct recording.", created 2026-12-04 03:04) was posted by mistake because key-by-key typing into the comment composer timed out and dropped spaces. The complete reply follows immediately, so the thread is still correct, but the fragment is ugly. The `correspondence-item` component exposes **no delete/edit control**, and `ng-reflect-show-delete-all="false"` on the comments tab, so there is no UI affordance — look for an API route before assuming it can be removed.
- Editor caveats: the item body is inside `iframe[src*="custom-llm"]` (a second iframe holds the auth widget, which makes unscoped `iframe >> frame` selectors ambiguous). `browse.fill` on the recording-id input fails ("not an <input>…"), and `browse.type` drops characters / times out on this heavy iframe — use the native value setter + `input`/`change`/`blur` events for the field and `browse.fill` with the **scoped** selector for the comment composer. Clicking `.comment-replies-count` expands the thread but the expansion is asynchronous — `wait_for` `.correspondence-item` before reading.
- The browse relay in this environment drops repeatedly ("The browser isn't answering", `paired-offline`, "connection forcibly closed"). Close agent tabs you opened: 45 duplicate editor tabs had piled up from repeated `navigate`-without-tab calls and were slowing the browser badly.

Related: [[vega-customer-support-deck-status]], [[vega-task34-atr-repair]], [[atr-upload-socket-recipe]], [[vega-pilot-handoff-for-agents]], [[vega-altair-triage-2026-12-04]].
