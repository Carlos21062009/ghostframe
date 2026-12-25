$ErrorActionPreference = 'Stop'
$Repository = 'Carlos21062009/ghostframe'
$Tag = 'v1.3.0'
$Installer = Join-Path $PSScriptRoot '..\GhostFrame-Setup-1.3.0.exe'
$Notes = Join-Path $PSScriptRoot '..\RELEASE_NOTES_v1.3.0.md'
$ExpectedSha256 = 'd24e4006b03b3b6906421cc9354559d60cbae959b59f5e5d4f646b1c374b3689'

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  throw 'Install GitHub CLI from https://cli.github.com/'
}
gh auth status
if ($LASTEXITCODE -ne 0) { throw 'Run gh auth login first.' }
if (-not (Test-Path $Installer)) {
  throw "Copy GhostFrame-Setup-1.3.0.exe into the repository root. Expected: $Installer"
}
if (-not (Test-Path $Notes)) { throw "Release notes not found: $Notes" }

$ActualSha256 = (Get-FileHash $Installer -Algorithm SHA256).Hash.ToLowerInvariant()
if ($ActualSha256 -ne $ExpectedSha256) {
  throw "Installer checksum mismatch. Expected $ExpectedSha256 but received $ActualSha256"
}

gh release view $Tag --repo $Repository *> $null
if ($LASTEXITCODE -eq 0) {
  throw "Release $Tag already exists. Review it before creating or uploading assets."
}

gh release create $Tag $Installer --repo $Repository --title 'GhostFrame 1.3.0' --notes-file $Notes
if ($LASTEXITCODE -ne 0) { throw 'Release creation failed.' }
Write-Host "Release published: https://github.com/$Repository/releases/tag/$Tag" -ForegroundColor Green
