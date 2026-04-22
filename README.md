# Deep Research Orchestrator (DRO)

A headless, multi-agent research framework designed for the Gemini CLI. Mimic high-depth web research using your existing sub-agents with 60-90% token savings via "Instruction Anchors."

## Features
- **Headless & Parallel:** Dispatches multiple specialists to cover different angles of a topic.
- **Token Efficient:** Sub-agents read behavior protocols from local files.
- **Safe-to-Fail:** Includes preflight checks and strict citation tagging ([FETCHED], [SNIPPET-ONLY]).
- **Persistent:** Maintains a master research log for cross-agent knowledge sharing.

## Installation
```bash
gemini extensions install https://github.com/Abhishekpal92/deep-research-orchestrator
```

## Usage
1. **Scaffold a session:**
   ```bash
   skills/deep-research/scripts/new-session.sh [topic-slug]
   ```
2. **Follow the Orchestrator Skill:** The extension installs an agent skill that guides you through the Vectoring, Dispatch, and Synthesis phases.

## Directory Schema
```text
~/deep-research/
├── research-log.md           # Master Log
├── [Timestamp]_[Topic]/      # Session Folder
    ├── specs/                # Local logic anchors
    ├── raw_data/             # Specialist findings
    └── final_report.md       # Synthesized result
```
