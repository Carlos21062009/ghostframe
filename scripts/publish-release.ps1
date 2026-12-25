param(
  [string]$InstallerPath = ''
)

$ErrorActionPreference = 'Stop'
$Repository = 'Carlos21062009/ghostframe'
$Tag = 'v1.3.0'
$ProjectRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$Notes = Join-Path $ProjectRoot 'RELEASE_NOTES_v1.3.0.md'
$ExpectedSha256 = 'd24e4006b03b3b6906421cc9354559d60cbae959b59f5e5d4f646b1c374b3689'

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  throw 'Install GitHub CLI from https://cli.github.com/'
}
gh auth status
if ($LASTEXITCODE -ne 0) { throw 'Run gh auth login first.' }

if ([string]::IsNullOrWhiteSpace($InstallerPath)) {
  $Candidates = @(
    (Join-Path $ProjectRoot 'GhostFrame-Setup-1.3.0.exe'),
    (Join-Path (Join-Path $HOME 'Downloads') 'GhostFrame-Setup-1.3.0.exe')
  )
  $Installer = $Candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
} else {
  $Installer = (Resolve-Path $InstallerPath).Path
}

if (-not $Installer -or -not (Test-Path $Installer)) {
  throw 'Installer not found. Pass -InstallerPath with the path to GhostFrame-Setup-1.3.0.exe.'
}
if (-not (Test-Path $Notes)) { throw "Release notes not found: $Notes" }

$ActualSha256 = (Get-FileHash $Installer -Algorithm SHA256).Hash.ToLowerInvariant()
if ($ActualSha256 -ne $ExpectedSha256) {
  throw "Installer checksum mismatch. Expected $ExpectedSha256 but received $ActualSha256"
}

gh release view $Tag --repo $Repository *> $null
if ($LASTEXITCODE -eq 0) {
  $ExistingAsset = gh release view $Tag --repo $Repository --json assets --jq '.assets[] | select(.name == "GhostFrame-Setup-1.3.0.exe") | .name'
  if ($ExistingAsset) {
    throw 'The installer is already attached to this release. No file was replaced.'
  }
  gh release upload $Tag $Installer --repo $Repository
  if ($LASTEXITCODE -ne 0) { throw 'Could not upload installer to the existing release.' }
} else {
  gh release create $Tag $Installer --repo $Repository --title 'GhostFrame 1.3.0' --notes-file $Notes
  if ($LASTEXITCODE -ne 0) { throw 'Could not create the release and upload the installer.' }
}

gh release view $Tag --repo $Repository --json assets --jq '.assets[].name'
if ($LASTEXITCODE -ne 0) { throw 'Could not verify release assets.' }
Write-Host "GhostFrame 1.3.0 installer upload completed: https://github.com/$Repository/releases/tag/$Tag" -ForegroundColor Green
