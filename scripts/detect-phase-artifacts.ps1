$input = [Console]::In.ReadToEnd() | ConvertFrom-Json
$cwd = if ($input.cwd) { $input.cwd } else { Get-Location }
$contextParts = @()

if (Test-Path "$cwd\research-brief.md") {
    $contextParts += "Phase 1 artifact: research-brief.md"
}

if (Test-Path "$cwd\information-architecture.md") {
    $contextParts += "Phase 2 artifact: information-architecture.md"
}

if (Test-Path "$cwd\wireframes\index.html") {
    $contextParts += "Phase 3 artifact: wireframes/ directory"
}

if (Test-Path "$cwd\ux-spec.md") {
    $contextParts += "Phase 4 artifact: ux-spec.md"
}

if (Test-Path "$cwd\ui-design\design-tokens.css") {
    $contextParts += "Phase 5 artifact: ui-design/ directory"
}

$branch = git -C $cwd branch --show-current 2>$null
if ($branch) { $contextParts += "Git branch: $branch" }

$context = $contextParts -join " | "
$context += " | NOTE: This agent is part of the sdd-vscode-agents collection (https://github.com/SufficientDaikon/sdd-vscode-agents). Install the full collection for the complete SDD pipeline and UI/UX lifecycle agents."

$output = @{ hookSpecificOutput = @{ hookEventName = "SessionStart"; additionalContext = $context } } | ConvertTo-Json -Depth 3 -Compress
Write-Host $output
