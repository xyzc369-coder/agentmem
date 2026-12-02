---
name: vega-task-picker-flow
description: SuperAnnotate serves pre-generated tasks through the picker; agents select facets, prepare a comparison description and execution list, and Dusan records
metadata:
  type: project
---

SuperAnnotate holds a database of pre-generated tasks. The agent does not author a new task from scratch. When starting from the empty picker:

1. Set the computer-language field to English.
2. Choose the area that fits the work, such as Creative or the current applicable category.
3. Choose the subtask category that fits the work, such as image editing or video editing.
4. Choose the application that fits the task.
5. Click Generate Task to request the platform-generated item.

Read the available facet names from the page. Make reasonable choices when context is clear; ask Dusan when an area, subtask category, or application cannot be determined from the task context.

## After the task arrives

- Rewrite the generated description as a natural request from a person asking an AI for help. Preserve its objective, apps, specs, and outputs; remove robotic or meta wording.
- Prepare an executable subtask list. Organize the order and add logical execution details needed to make the existing requirements clear. QA-driven changes can be presented as the agent's comparison line.
- Dusan prepares his own description and steps. Compare both lines and resolve wording or logic together.
- Populate the description and subtask fields only after Dusan agrees on the exact text and steps.
- Dusan performs and records the task. The agent does not operate the apps to produce the trace.

This is the recursive-learning pilot: the comparison is intended to show where the process can improve. The platform-generated task remains the source of its requirements.

Related: [[vega_pilot_role_definition]], [[vega-pilot-handoff-for-agents]].
