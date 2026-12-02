---
name: vega-pilot-role-definition
description: The Vega/Altair AI pilot uses two-layer checking; agents handle pre-generated task setup and a comparison line, while Dusan records and decides
metadata:
  type: project
---

The pilot uses AI in parallel with Dusan to identify improvement areas accurately. The model is two-layer checking with the human in the loop:

1. Dusan records the task on screen. The human trace is always his.
2. The agent independently prepares a humanized task description and an executable subtask sequence from the platform-generated task. This is the comparison line.
3. Dusan creates or reviews his own line, compares both, and makes the final decision. His version ships.

## Task picker and preparation

SuperAnnotate assigns tasks from its pre-generated database; agents do not invent a new task. When the picker is empty, the agent may:

- Set the computer-language field to English.
- Choose the area, subtask category, and application that fit the work. Read the available choices from the item page. Ask Dusan when the right facet is genuinely unclear; do not pause for routine selections.
- Click Generate Task to request a platform-generated item.

After the item arrives, prepare a natural human request-style description and an execution list with enough logic to make the steps clear and runnable. The agent may organize, clarify, and add execution detail that follows the generated requirements or QA feedback. Preserve the task objective, design, applications, specifications, and outputs. Do not invent unrelated requirements or deliverables.

Label the agent version comparison-only. Dusan creates his own version and compares. Populate the SuperAnnotate description and subtask fields only after Dusan and the agent have agreed on the exact wording and step list. Dusan performs the task and recording; the agent never performs or records it.

## ATR responsibilities

Agents may inspect recordings, independently map steps to existing subtasks, annotate milestones, and verify step counts, files, IDs, Sources, and processing state. State differences as observations; Dusan decides what ships.

Related: [[vega-atr-agent-instructions]], [[vega-task-picker-flow]], [[vega-batch4-prep-boundary]], [[vega-pilot-handoff-for-agents]].
