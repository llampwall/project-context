$ErrorActionPreference = 'Stop'

function Get-RepoRoot {
  $root = & git rev-parse --show-toplevel 2>$null
  if (-not $root) { return $null }
  return $root.Trim()
}

$repoRoot = Get-RepoRoot
if (-not $repoRoot) {
  Write-Error 'Not inside a git repository.'
  exit 1
}
Set-Location $repoRoot

$hooksDir = Join-Path $repoRoot '.githooks'
New-Item -ItemType Directory -Force -Path $hooksDir | Out-Null

$postCommitShLines = @(
  '#!/bin/sh',
  'ROOT="$(git rev-parse --show-toplevel 2>/dev/null)"',
  'if [ -z "$ROOT" ]; then',
  '  exit 0',
  'fi',
  'HOOK="$ROOT/.githooks/post-commit.ps1"',
  'if command -v pwsh >/dev/null 2>&1; then',
  '  pwsh -NoProfile -ExecutionPolicy Bypass -File "$HOOK"',
  'else',
  '  powershell -NoProfile -ExecutionPolicy Bypass -File "$HOOK"',
  'fi',
  'exit 0'
)
$postCommitSh = $postCommitShLines -join "`n"

$postCommitPs1Lines = @(
  "$ErrorActionPreference = 'Stop'",
  '',
  'function Get-RepoRoot {',
  '  $root = & git rev-parse --show-toplevel 2>$null',
  '  if (-not $root) { return $null }',
  '  return $root.Trim()',
  '}',
  '',
  '$repoRoot = Get-RepoRoot',
  'if (-not $repoRoot) { exit 0 }',
  'Set-Location $repoRoot',
  '',
  '$gitDirRaw = (& git rev-parse --git-dir).Trim()',
  'if ([IO.Path]::IsPathRooted($gitDirRaw)) {',
  '  $gitDir = $gitDirRaw',
  '} else {',
  '  $gitDir = Join-Path $repoRoot $gitDirRaw',
  '}',
  '',
  "$lockFile = Join-Path $gitDir 'maintainer-hook.lock'",
  "$logFile = Join-Path $gitDir 'maintainer-hook.log'",
  '',
  'function Log([string]$msg) {',
  "  $ts = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'",
  '  Add-Content -Path $logFile -Value "[$ts] $msg"',
  '}',
  '',
  "if ($env:EVERYCODE_MAINTAINER_RUNNING -eq '1') { exit 0 }",
  'if (Test-Path $lockFile) { exit 0 }',
  '',
  "$env:EVERYCODE_MAINTAINER_RUNNING = '1'",
  'New-Item -ItemType File -Force -Path $lockFile | Out-Null',
  '',
  'try {',
  "  Log 'post-commit hook start'",
  '',
  "  $bin = if ($env:EVERYCODE_BIN) { $env:EVERYCODE_BIN } else { 'coder' }",
  '  if (-not (Get-Command $bin -ErrorAction SilentlyContinue)) {',
  '    Log "Every Code not found: $bin"',
  '    exit 0',
  '  }',
  '',
  "  $notesDir = Join-Path $repoRoot 'docs/project_notes'",
  '  if (-not (Test-Path $notesDir)) {',
  '    $bootstrapPrompt = (',
  '      ''You are a non-interactive maintainer. Use the project-context skill to create docs/project_notes/ with these files only: '' +',
  '      ''operating_brief.md, key_facts.md, adrs.md, bugs.md, worklog.md. Keep them concise and structured. Do not touch any other paths.''',
  '    )',
  "    Log 'bootstrapping docs/project_notes'",
  '    $bootstrapOut = & $bin --no-approval $bootstrapPrompt 2>&1',
  '    if ($bootstrapOut) { $bootstrapOut | Add-Content -Path $logFile }',
  '  }',
  '',
  '  $summary = & git show -1 --name-status --stat 2>&1',
  '  $full = & git show -1 2>&1',
  '',
  '  $promptLines = @(',
  '    ''You are a non-interactive maintainer. Update only docs/project_notes/* (operating_brief.md, key_facts.md, adrs.md, bugs.md, worklog.md).'',',
  '    ''Rules:'',',
  '    ''- Only edit those files; do not touch anything else.'',',
  '    ''- If nothing meaningful changed for the notes, make no edits.'',',
  '    ''- Enforce no duplication: worklog links should not repeat; ADRs are constraints; key_facts are lookup truths; bugs are recurring/scary only.'',',
  '    '''',',
  '    ''Commit summary:'',',
  '    $summary,',
  '    '''',',
  '    ''Commit diff:'',',
  '    $full',
  '  )',
  '  $prompt = $promptLines -join "`n"',
  '',
  "  Log 'running maintainer'",
  '  $out = & $bin --no-approval $prompt 2>&1',
  '  if ($out) { $out | Add-Content -Path $logFile }',
  "  Log 'post-commit hook end'",
  '}',
  'catch {',
  '  Log ("error: " + $_.Exception.Message)',
  '}',
  'finally {',
  '  Remove-Item -Force -ErrorAction SilentlyContinue $lockFile',
  '  Remove-Item Env:EVERYCODE_MAINTAINER_RUNNING -ErrorAction SilentlyContinue',
  '}'
)
$postCommitPs1 = $postCommitPs1Lines -join "`n"

Set-Content -Path (Join-Path $hooksDir 'post-commit') -Value $postCommitSh
Set-Content -Path (Join-Path $hooksDir 'post-commit.ps1') -Value $postCommitPs1

& git config core.hooksPath .githooks

try {
  & git ls-files --error-unmatch .githooks | Out-Null
} catch {
  Write-Host 'Note: .githooks is not tracked. Add it if you want the hooks in version control.'
}

Write-Host 'Maintainer hook installed.'
