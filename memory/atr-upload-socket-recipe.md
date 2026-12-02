# ATR upload via socket (approved-by-agent recipe)

How to approve/trigger an Agent Trace Recorder upload for a recording, programmatically.
Verified working 2026-12-02 on b5ede5a2-e7a4-400b-8b6d-7528b319acae (v3 uploaded).

## Endpoints (backend http://127.0.0.1:5328, local-trust, NO auth)
- `GET /api/recordings` — `uploaded_recordings` / `not_uploaded_recordings` arrays; row key: `name` (= task uuid = recording_name), `task_name` holds only the uuid, `task_id` separate field
- `GET /api/task/{id}/versions` — `current_version`, `last_uploaded_version`, `has_local_changes`, per-version `source`/`platform`/`uploaded_at`
- `GET /api/uploads/status` — `active_uploads` (phase, progress, current_file, total_files)
- `GET /api/preflight` — blockers, `hard_blockers`, s3_only mode, upload speed
- `GET /api/profile` — logged-in SA account email
- App logs: `C:\Users\xyzc\AppData\Roaming\Agent Trace Recorder\runtime\logs\electron.log` (backend stdout/stderr mirrored here; strip ANSI codes)

## The upload itself
- There is NO REST approve/upload endpoint. The UI sends socket.io v4 event
  `upload_recording` with payload `{"recording_name": "<name>"}` and ack `upload_recording_ack`.
- UI gates before sending: preflight OK, `processing_state: complete`, capture checklist `ready_for_upload`, description >= 20 chars.
- Upload runs server-side and continues even if the client disconnects. ~5-10 min for 21 files (incl. big html.jsonl), ends with "Writing remote version manifest".

## Client requirements (critical)
1. Keep exactly ONE long-poll GET open at all times (engine.io polling; timeout 75s).
2. Answer engine.io ping (`2`) with POST (`3`) immediately, or session dies:
   backend logs `Invalid session <sid>` (see electron.log).
3. Sequence: handshake GET (`0{"sid":...}`) -> POST `40` (namespace connect) ->
   POST `420["upload_recording",{"recording_name":"..."}]` (4=MESSAGE, 2=EVENT, 0=ack id 0)
   -> poll and watch `upload_recording_progress` / `upload_recording_ack` / `upload_recording_complete`.
4. PowerShell `Invoke-WebRequest` CANNOT do this: no concurrent poll+pong; its timeouts
   kill the long-poll and the session invalidates silently.
5. Working client: `C:\Users\xyzc\Documents\rest\Altair-Batch4-prep\atr_socket_upload.py`
   (stdlib-only Python 3.14, no pip installs — machine has no socketio/requests/websocket libs).

## Success evidence (2026-12-02)
- ack: `{"status":"succeed","queue_position":1}`; progress to `21/21` then manifest write
- `/api/task/{id}/versions` then showed `last_uploaded_version: 3`, v3 `uploaded_at 13:30:20Z, source desktop`

## Context
- Debug Chrome with SA logged in as milodule3@gmail.com: CDP on 127.0.0.1:9222 (profile built by prep_chrome_debug_profile.ps1).
- SA submit is still done by Dusan in the browser; this recipe only covers the ATR-side approve/upload.
