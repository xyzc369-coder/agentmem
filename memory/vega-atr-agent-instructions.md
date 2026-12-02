---
name: vega-atr-agent-instructions
description: Reusable agent instructions for Project Vega + Agent Trace Recorder (ATR) recording inspection, step assignment, and verification
metadata:
  type: project
---

# Project Vega + ATR Agent Instructions

> [!IMPORTANT]
> **AI IS REQUESTED, NOT FORBIDDEN:** This is the **first pilot program where AI assistance is explicitly requested** (not forbidden). **This is part of reinforcement learning**, so AI agents are expected to actively assist with ATR recording inspection, step-to-subtask mapping, milestone annotation, and verification.

## 1. Context & Purpose
In Project Vega, tasks are recorded using **Agent Trace Recorder (ATR)** alongside OBS. After recording, each trace must have:
1. A complete `task_description`
2. Attached `initial_files` (before-task source files) and `final_files` (after-task deliverables)
3. `html.jsonl` browser DOM capture (non-empty when a browser is used)
4. Every reduced step (`0..N-1`) mapped to a `plan_segment` in `step_annotations.json`, with key milestone steps marked `important: true` and annotated with a clear `note`.

## 2. Key Paths & Endpoints
- **ATR Backend API**: `http://127.0.0.1:5328/api/recordings` (lists `not_uploaded_recordings` and `uploaded_recordings` with `task_id`, `creation_time`, `has_initial_files`, `has_final_files`, `task_description`, `processing_state`).
- **Recordings Directory**: `C:\Users\xyzc\AppData\Roaming\Agent Trace Recorder\runtime\Recordings\<recording_id>\`
  - `task.json` & `task_name.json` — task metadata, `task_description`, `attachments.initial`, `attachments.final`, `processing_validation` (`clip_count`, `reduced_event_count`).
  - `initial_files/` & `final_files/` — attached before/after product files.
  - `html.jsonl` — browser DOM snapshots (verify non-empty if browser was used).
  - `reduced_events_vis.jsonl` — one JSON object per reduced step (`0..N-1`), containing `id`, `action`, `description`, `start_time`, `end_time`, `target`, `axtree`.
  - `step_annotations.json` — step-to-subtask mapping and milestone notes.

## 3. Step-by-Step Workflow
1. **Identify the target recording**:
   - Query `http://127.0.0.1:5328/api/recordings` and sort by `creation_time` descending.
   - If multiple candidate recordings exist or task info is ambiguous, ask the user/coordinator before modifying anything.
2. **Verify metadata, files, and DOM capture**:
   - Inspect `task.json` in the recording folder.
   - Confirm `task_description` is populated, `initial_files/` and `final_files/` contain the expected before/after files, `processing_state` is `complete`, and `html.jsonl` is non-empty (if browser activity occurred).
3. **Analyze `reduced_events_vis.jsonl`**:
   - Count total steps (`N`, indexed `0` to `N-1`).
   - Scan `start_time` and `description` (especially `Type:` milestones and app/slide transitions) to identify exact step boundaries for each sub-task.
4. **Generate `step_annotations.json`**:
   - Schema:
     - `version`: `1`
     - `updated_at`: ISO-8601 UTC timestamp
     - `step_notes`: dict keyed by `"0"` .. `"N-1"`, each with `{ "step_id": int, "important": bool, "note": str, "plan_segment_id": str }`
     - `plan_segments`: list of `{ "id": str, "description": str, "order": int, "ranges": [{"start_step_id": int, "end_step_id": int}] }`
   - Ensure every step `0..N-1` is covered contiguously without gaps, and mark key transition/milestone steps with `important: true` and a concise `note`.
5. **Verify**:
   - Confirm `len(step_notes) == reduced_event_count` and all `plan_segments` ranges are contiguous.

---

## Attribution & Sign-Off
- **Author / Signed by:** Chris (`christopher_sme`)
- **Role:** SuperAnnotate AI Operations Senior Associate
- **Team:** SME Staff / SME Ops Team
