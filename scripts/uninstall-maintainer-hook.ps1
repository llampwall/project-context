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

$hooksPathRaw = & git config --get core.hooksPath 2>$null
$hooksPath = if ($hooksPathRaw) { $hooksPathRaw.Trim() } else { '' }
if ($hooksPath -eq '.githooks') {
  & git config --unset core.hooksPath
  Write-Host 'Unset core.hooksPath (was .githooks).'
} elseif ($hooksPath) {
  Write-Host ("core.hooksPath left unchanged: " + $hooksPath)
} else {
  Write-Host 'core.hooksPath was not set.'
}

$hooksDir = Join-Path $repoRoot '.githooks'
$postCommit = Join-Path $hooksDir 'post-commit'
$postCommitPs1 = Join-Path $hooksDir 'post-commit.ps1'

if (Test-Path $postCommit) {
  Remove-Item -Force $postCommit
  Write-Host 'Removed .githooks/post-commit.'
} else {
  Write-Host 'No .githooks/post-commit found.'
}

if (Test-Path $postCommitPs1) {
  Remove-Item -Force $postCommitPs1
  Write-Host 'Removed .githooks/post-commit.ps1.'
} else {
  Write-Host 'No .githooks/post-commit.ps1 found.'
}

if (Test-Path $hooksDir) {
  $remaining = Get-ChildItem -Path $hooksDir -Force
  if ($remaining.Count -eq 0) {
    Remove-Item -Force $hooksDir
    Write-Host 'Removed empty .githooks directory.'
  } else {
    Write-Host 'Left .githooks directory (not empty).'
  }
}
