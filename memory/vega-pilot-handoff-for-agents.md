---
name: vega-pilot-handoff-for-agents
description: Handoff for agents in the Vega/Altair pilot: authorized picker use, comparison drafting, ATR inspection, hard boundaries, and escalation
metadata:
  type: project
---

# Vega/Altair AI Pilot — Agent Handoff

Read this file before Vega/Altair work. It explains what agents can do and where Dusan remains the decision maker.

## 1. Pilot model

The pilot requests active AI assistance so weak spots can be isolated accurately. The model is two-layer checking: Dusan performs and records the task; the agent prepares an independent comparison line; Dusan reviews both and decides what ships. The agent never performs or records the task on screen.

The platform-generated task is the source of its objective and requirements. The agent helps prepare the task wording and execution logic in parallel with Dusan.

## 2. Authority and scope

The signed pilot instructions by Chris, SuperAnnotate AI Operations Senior Associate, request AI assistance for ATR inspection, step-to-subtask mapping, milestone annotation, and verification. Dusan's workflow clarification on 2026-12-02 also directs agents to operate the task picker when appropriate and prepare a humanized description plus execution subtasks for comparison. The earlier Batch4 restriction against agent-authored drafts is superseded by this clarification for the comparison workflow.

The pre-pilot prohibitions remain in force outside this pilot scope. Do not re-litigate them for work explicitly covered here. Ask Dusan if a genuinely new activity is outside the listed scope.

## 3. Authorized agent work

1. Task picker: when starting from an empty picker, enter English as the computer language, choose the appropriate area, subtask category, and application, then click Generate Task to fetch a pre-generated item. Use the page's current facet names. Ask Dusan only when the correct choice is unclear.
2. Task preparation: rewrite the platform-generated description in natural request style and build an executable subtask list. The agent may clarify order and add execution logic that follows the generated requirements or explicit QA feedback. Preserve the task objective, design, apps, specifications, and outputs. Do not invent unrelated requirements.
3. Comparison: label agent wording and execution logic as comparison-only. Dusan creates or reviews his own line and makes the final decision.
4. Population: populate the SuperAnnotate description and subtask fields only after Dusan agrees on the exact description and step list. Do not trigger validation, acceptance, or submission unless separately directed.
5. ATR inspection: inspect task.json, task_name.json, step_annotations.json, reduced_events_vis.jsonl, attachments, processing state, and html.jsonl when relevant.
6. Step mapping: generate or verify step_annotations.json. Every reduced step 0..N-1 must be covered contiguously without gaps or overlaps.
7. Milestone annotation: mark important steps with concise reason notes.
8. Verification: check step counts, segment coverage, attachments, recording ID, Sources, and processing state.

All agent-prepared content remains labeled as a comparison until Dusan's review.

## 4. Hard boundaries

- Never perform the assigned task on screen or create the human recording. That work is Dusan's.
- Never invent a new task, objective, deliverable, application, value, or requirement. Execution detail must follow the platform-generated task or explicit QA feedback.
- Do not modify raw event timestamps or patch ATR to evade QA.
- Do not fabricate recording IDs, mark uploads complete early, or reuse another task's recording.
- The human's final judgment determines what ships.

## 5. Operational facts

- ATR backend: http://127.0.0.1:5328/api/recordings. Use PowerShell Invoke-RestMethod; browser tools cannot access loopback here. The list endpoint may truncate descriptions; read the task's task_name.json on disk when permitted.
- Recordings: C:\Users\xyzc\AppData\Roaming\Agent Trace Recorder\runtime\Recordings\<recording_id>\
- Dusan-facing worksheets, guides, and comparison documents are HTML, never Markdown. Use dark cards (#0b1120 background, #1e293b cards, #334155 borders, #38bdf8 accent), badge chips, and a print-friendly media block.
- Batch4 items 00039, 00273, 00275, 00276, and 00277 are staged in C:\Users\xyzc\Documents\rest\Altair-Batch4-prep\.
- Known QA false-positive: “SuperAnnotate is visible” may match ATR's own Windows app id ai.superannotate.agenttracerecorder in the accessibility tree. Object with evidence; never re-record or patch the recorder to satisfy a self-match.

## 6. Working agreements

- Dusan dictates messages; confirm ambiguous speech-to-text artifacts.
- For nontrivial durable findings, update shared memory and run memsync.
- Deliverables are comparison-only until Dusan agrees; the agent never records.

## 7. Escalation

A new activity type outside this scope, a platform policy change, or an unresolved QA conflict requires presenting the evidence to Dusan and getting direction. Do not silently expand scope or refuse work covered by this pilot.

Related: [[vega-atr-agent-instructions]], [[vega_pilot_role_definition]], [[vega-task-picker-flow]], [[vega-batch4-prep-boundary]].
