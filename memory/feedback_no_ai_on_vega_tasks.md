---
name: no-ai-on-vega-tasks
description: "Historical pre-pilot restriction; the signed Vega AI pilot now permits task-picker and comparison prep, while Dusan alone records"
metadata: 
  node_type: memory
  type: feedback
  originSessionId: 0506dde1-b966-421e-a401-2271c5b45b0b
  modified: 2026-09-25T08:41:16.773Z
---

## Current scope clarification (2026-12-02)

This note records the pre-pilot restriction and is superseded within the signed AI pilot by [[vega-atr-agent-instructions]], [[vega-pilot-role-definition]], and [[vega-task-picker-flow]]. For the current pilot, agents may operate the task picker, rewrite the platform-generated description as a human request, prepare execution subtasks as a comparison line, and inspect or verify ATR recordings. Populate task fields only after Dusan agrees on the exact text and steps. Dusan alone performs and records the computer-use task. Do not extend this pilot permission to unrelated Vega work.

Never perform the recorded computer-use task itself. The earlier blanket ban on writing or rewriting Task Descriptions/Sub-Tasks and producing a comparison line is historical for this pilot; it does not override the current signed pilot and Dusan's 2026-12-02 clarification.

**Why:** The Vega Instructions and Production Onboarding Guide state in bold that closed-source LLMs — ChatGPT, Claude, Gemini — are *strictly prohibited by contract*. "All annotations should be completed using human expertise and judgment only." Consequences named in the docs: work rejected and unpaid, removal from the project and contributor pool. The whole point of the project is capturing authentic *human* computer-use traces to train AI; AI-generated traces would be fraudulent data. The submission checklist has "no AI tools used during execution" as a hard item, and "AI was used during execution" as an explicit rejection ground.

**How to apply outside the current pilot:** Treat this as historical guidance for work not covered by the signed AI pilot. For pilot work, follow the current scope clarification above and the linked role definition.

What IS fine to help with: tooling and troubleshooting (ATR/OBS/browser extension setup, install steps), explaining what the guidelines require, formatting the user's own reference material, platform/UI questions about where fields live and what they mean. See [[project-vega-workflow]] and [[reference-vega-materials]].

**Incident this rule came from (2026-09-25):** I began rebuilding the user's Industrial Revolution Google Slides deck via browser automation before reading the project PDFs. A background agent got as far as a title slide, agenda slide, theme, and 9 sourced images before I read the guidelines and halted it. Read the governing docs *before* acting on this kind of request, not after.
