---
name: vega-altair-task-mapping-2026-12-03
description: Project 40482 folder 290988 mapping, workflow/status rules, editor iframe indices, and Task 35/67/70 ATR candidates as of 2026-12-03
metadata:
  type: project
---

Project 40482, folder 290988 currently maps: Task 35 = SuperAnnotate item 208607991, Task 70 = 209730062, and Task 67 = 209730059.

Workflow 5319 uses statuses 1 GenTask, 12 Returned, 22 WorkTask, and 23 Verify_Before_Sending_To_QC. "GenSubmitted" is not a workflow-5319 status and removes items from the assigned queue, so do not treat a platform-wide GenSubmitted mark as task completion.

The Items API URL can be captured from network traffic, but do not drive SuperAnnotate with a direct fetch unless the working pattern is revalidated. On 2026-12-03 Task 70 was absent from the returned items while 209730268 (Batch4 00276) was present.

The editor form is inside `iframe[src*="custom-llm"]`. It exposes six ProseMirror editors: indices 0/1 are Description, 2/3 Sub-Tasks, and 4/5 Sources; input index 6 is Recording id. Task 35's corrupted on-screen state persisted across reload; do not assume it was transient rendering. Save resets the on-screen timer; Reload preserves it.

ATR mappings:

- Task 35 primary candidate: `5e781cdd-322a-4d38-b71b-10ef3bee77cb`, v0009 uploaded, processing complete, 204 steps, four plan segments, 769-char description. The four segments cover converting Budget via Sheets to `budget.csv`; importing `articles.csv` and `budget.csv` into the journalism schema; flagging politics/business/sports articles over 120% of budget as `needs_review`; and exporting/verifying `updated_articles.csv`.
- Task 35 alternate: `ec5e0120-aebd-4c7b-a889-e33da2c8aa89`, v3 uploaded, also matches the description. The existing handoff still specifies the primary candidate.
- Task 67 candidate: `6edeb7a9-5408-4a5e-b967-f09ad1b70ce0`, SwiftHaul Logistics 30-second promo video in Shotcut, v4 uploaded, processing complete.
- Task 30 candidate: `9016d60d-2c54-4352-b14d-4eaa792d3c75`, Annual Legal & Compliance Training Video in Shotcut, v3 uploaded, processing complete. Dusan must decide whether to reuse it or re-record.

Local ATR endpoints are `http://127.0.0.1:5328/api/recordings` and `http://127.0.0.1:5328/api/task/<uuid>`. Related: [[vega-task35-rework]], [[swarm-2026-12-03-verifier-findings]], [[vega-pilot-handoff-for-agents]], [[vega2-task-assignment-knowledge]].
