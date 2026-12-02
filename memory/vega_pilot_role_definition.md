---
name: vega-pilot-role-definition
description: "The Vega/Altair AI pilot's actual purpose — two-layer checking with Dusan in the loop; Aura provides a comparison line, never the source of truth"
metadata:
  type: project
---

The pilot deliberately uses AI as much as possible **to accurately isolate areas that need improvement**. The work model is **two-layer checking with a human in the loop at the center**:

1. **Dusan does the task** (the recorded human trace — always his)
2. **Aura checks / inspects** (layer 1): own independent rendering, annotation pass, and mechanical verification laid *alongside* Dusan's version, so the diff exposes weak spots
3. **Dusan checks again** (layer 2, final): he sees the comparison, adopts or discards, and **his word ships**

**Why:** Dusan predicted the stall time from unwritten instructions; Chris (SME Ops) said "doesn't matter, we're going to work — is it going to be OK?" The measurement value comes from AI trying its hardest in parallel — that's what makes the isolation of improvement areas *accurate*. Aura's view and work are explicitly highly valued here.

**Task creation is a picker, not a design step (clarified 2026-12-02):** Nobody authors tasks — the platform has a database of generated tasks. The flow: choose language (English as system language) → choose area (Creative or the other category — exact name from item page) → choose subtask category (image editing / video editing / …) → choose the application → click **Get Task**. The platform then assigns the item *with a pre-generated description*. Even descriptions are platform-generated; the human/AI work on them is only the humanized reword into natural request style. "Creating a task" was never on the table — which resolves the earlier authorship question entirely.

**This is recursive learning:** first program attempting recursive learning with heavy human + AI involvement. The pilot studies the collaboration itself.

**How to apply:**
- Do **NOT** create tasks, change tasks, or touch task substance (design, purpose, subtask structure, step content). No exceptions. The taxonomy picker selections may be discussed/mechanically filled, but the **Get Task** click and item acceptance are Dusan's.
- Do provide: a full **parallel pass** (labeled comparison-only in any HTML worksheet, never framed as submission-ready), ATR inspection + mechanical verification (step mapping, contiguity, important-tag notes, files, IDs), and QA-prep flags with concrete fix paths.
- State differences as observations ("my line says X, your version says Y") — the judgment call is always Dusan's.
- Format rule: comparison artifacts in HTML, never .md.

Related: [[vega-atr-agent-instructions]] (the signed pilot authorization), [[vega_batch4_prep_boundary]], [[no-ai-on-vega-tasks]] (pre-pilot rule, still governs anything outside the pilot's written scope).
