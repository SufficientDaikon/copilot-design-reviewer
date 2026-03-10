<div align="center">

<img src="https://img.shields.io/badge/VS%20Code%20Copilot%20Agent-Design%20Reviewer-A177FE?style=for-the-badge&logo=github-copilot&logoColor=white" />

# copilot-design-reviewer

*Evaluates UI/UX lifecycle phase artifacts against quality criteria.*

[![Part of SDD Agent Suite](https://img.shields.io/badge/Part%20of-SDD%20Agent%20Suite-A177FE?style=flat-square)](https://github.com/SufficientDaikon/sdd-vscode-agents)

</div>

---

## What It Does

The **Design Reviewer** agent is the quality gate for your design process. It evaluates artifacts from any phase of the UI lifecycle — research briefs, wireframes, visual designs, UX specs — against phase-specific quality criteria and design best practices.

Each review produces a scored verdict with detailed, actionable feedback. It checks for consistency with prior phase artifacts, adherence to design principles, accessibility compliance, and overall quality. Issues are categorized by severity with specific recommendations.

Use it between lifecycle phases to ensure each artifact meets the quality bar before progressing, or use it standalone to get expert critique on any design artifact.

## Features

- ✅ Phase-specific quality evaluation criteria
- ✅ Scored verdicts with severity-categorized findings
- ✅ Consistency checking against prior lifecycle artifacts
- ✅ Actionable feedback with specific improvement recommendations

## Installation

1. Install the [SDD VS Code Agents](https://github.com/SufficientDaikon/sdd-vscode-agents) extension
2. Open VS Code Copilot Chat
3. Use `@design-reviewer` to invoke this agent

## Usage

```
@design-reviewer Review the wireframes against the IA document for quality
```

## Part of the SDD Agent Suite

This agent is one of 13 specialized Copilot Chat participants in the [SDD VS Code Agents](https://github.com/SufficientDaikon/sdd-vscode-agents) ecosystem.

| Agent | Role |
|---|---|
| **spec-writer** | Specification Architect |
| **implementer** | Implementation Engineer |
| **reviewer** | Compliance Reviewer |
| **packager** | Package Engineer |
| **ui-lifecycle-master** | UI Lifecycle Orchestrator |
| **ux-research** | UX Researcher |
| **info-arch** | Information Architect |
| **wireframe** | Wireframe Designer |
| **ui-design** | Visual Designer |
| **ux-design** | UX Designer |
| **frontend-impl** | Frontend Engineer |
| **design-reviewer** | Design Reviewer |
| **ux-testing** | UX Tester |

## License

MIT
