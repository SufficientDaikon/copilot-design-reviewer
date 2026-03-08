# copilot-design-reviewer

> **Part of [sdd-vscode-agents](https://github.com/SufficientDaikon/sdd-vscode-agents)** — install the full collection for the complete SDD pipeline + UI/UX lifecycle.

A VS Code Copilot agent plugin that reviews UI/UX design lifecycle artifacts against phase-specific criteria and best practices.

## What it does

The **design-reviewer** agent acts as a quality gate between lifecycle phases:
- Reviews each phase artifact against phase-specific criteria
- Scores artifacts on a multi-dimensional rubric
- Issues PASS/CONDITIONAL/FAIL verdicts
- Identifies gaps, inconsistencies, and accessibility issues
- Ensures design decisions carry forward through the pipeline

## Hooks included

| Hook | Event | What it does |
|------|-------|-------------|
| **Phase artifact detection** | `SessionStart` | Scans for all lifecycle artifacts (research brief, IA, wireframes, UX spec, UI design) to understand what phase you're in |
| **Review verdict** | `Stop` | Surfaces the review verdict and score when the session ends |

## Install

### Via Copilot CLI
```bash
copilot plugin install SufficientDaikon/copilot-design-reviewer
```

### Via VS Code settings

Clone the repo and add to your `settings.json`:
```json
"chat.plugins.paths": {
    "/path/to/copilot-design-reviewer": true
}
```

### Via local path
```bash
git clone https://github.com/SufficientDaikon/copilot-design-reviewer.git
copilot plugin install ./copilot-design-reviewer
```

## Usage

Switch to the **design-reviewer** agent in VS Code chat, then:
```
Review the wireframes in wireframes/ against the IA document
```
**Expected output**: A scored review with PASS/CONDITIONAL/FAIL verdict and actionable feedback.

## Pipeline position

```
Each phase -> **design-reviewer** -> next phase
```

## Full collection

This agent works best as part of the full SDD + UI/UX pipeline. Install all 13 agents:

```bash
copilot plugin install SufficientDaikon/sdd-vscode-agents
```

See the [full collection](https://github.com/SufficientDaikon/sdd-vscode-agents) for documentation and the complete agent list.

## License

MIT
