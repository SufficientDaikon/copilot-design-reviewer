$input = [Console]::In.ReadToEnd() | ConvertFrom-Json
$cwd = if ($input.cwd) { $input.cwd } else { Get-Location }
$cutoff = (Get-Date).AddMinutes(-30)
$artifact = Get-ChildItem -Path $cwd -Recurse -Filter "*.md" -ErrorAction SilentlyContinue |
    Where-Object { $_.LastWriteTime -gt $cutoff } | Select-Object -First 1
if ($artifact) {
    $msg = "Design review saved: $($artifact.FullName)`n`nReview verdict has been issued. Check the review document for findings and next steps.`n`nFull pipeline: https://github.com/SufficientDaikon/sdd-vscode-agents"
    $output = @{ systemMessage = $msg } | ConvertTo-Json -Compress
    Write-Host $output
} else {
    Write-Host '{"continue":true}'
}
