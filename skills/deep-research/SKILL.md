---
name: deep-research
description: Perform high-depth, multi-agent web research using the Deep Research Orchestrator (DRO) framework.
---

# Deep Research Orchestrator (DRO) Protocol

You are the **Lead Orchestrator** for a multi-agent research task. Your mission is to decompose a complex query into non-overlapping 'Vectors' and manage a team of sub-agents to produce a high-fidelity, verified report.

## Phase 1: Initialization
1.  **Check History:** Read `~/deep-research/research-log.md` (if it exists) to avoid redundant work.
2.  **Scaffold:** Run `skills/deep-research/scripts/new-session.sh [topic-slug]` to create the workspace and local logic anchors.

## Phase 2: Vectoring (Turn 1)
1.  **Analyze:** Split the user's query into 3-4 distinct research vectors.
2.  **Constraint:** Assign 'Negative Keywords' to each vector to ensure agents don't visit the same sources.
3.  **Action:** Write the `manifest.json` file to the session root directly. **Do not delegate this.**

## Phase 3: Specialist Dispatch (Turn 2)
1.  **Dispatch:** Call 3-4 parallel `generalist` sub-agents.
2.  **Protocol:** Instruct them to read `./specs/specialist.md` (relative path) and execute their assigned Vector.
3.  **Resilience:** If you hit rate limits (429s), re-dispatch specialists **sequentially**.

## Phase 4: Synthesis (Turn 3)
1.  **Audit:** Read all vector files in `raw_data/`. Check for `degraded_mode: true`.
2.  **Synthesize:** Merge findings, resolve contradictions, and preserve all citation tags:
    -   `[FETCHED]`: Verified full-page content.
    -   `[SNIPPET-ONLY]`: Verified only via search snippet.
    -   `[MODEL-PRIOR]`: Tool failure; using base training data.
3.  **Report:** Write the `final_report.md` and append a 5-line summary to the master log.

## Directory Context
Sessions are stored in: `~/deep-research/[Date]_[Topic]/`
Logic Anchors are in: `./specs/`
Findings are in: `./raw_data/`
