---
name: vega-00277-qa-prep
description: Comparison draft for Batch4 item 00277 turns the 12-row icon CSV into SVG and 2x PNG outputs and resolves a filename conflict for review
metadata:
  type: project
---

SuperAnnotate item 209730269 is P_Altair_Batch4_00277. The generated task uses Inkscape to create 12 icons from `icon_specs.csv`, with SVGs in `svg_source`, 2x PNGs organized into `exports\UI`, `exports\Marketing`, and `exports\System`, plus `exports\summary.txt`. No QA comments were present when reviewed.

Codex prepared `C:\Users\xyzc\Documents\rest\Altair-Batch4-prep\P_Altair_Batch4_00277_QA-aligned-prep.html` as a comparison-only draft. The generated task has inconsistent PNG naming: its description says `icon__<icon_name>.png`, but its example is `icon_UI_home.png` and its subtasks map UI→UI, Marketing→MK, and System→SYS. The draft resolves this as `icon_<category-code>_<icon_name>.png` and flags the interpretation for Dusan to confirm.

The SuperAnnotate description and subtasks have not been changed, validated, or submitted. Dusan performs and records the task and decides what ships.

Related: [[vega-batch4-prep-boundary]], [[vega-pilot-handoff-for-agents]], [[vega-task-picker-flow]].
