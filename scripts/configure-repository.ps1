$ErrorActionPreference = 'Stop'
$Repository = 'Carlos21062009/ghostframe'
$Description = 'Open-source AI desktop agent for Windows. Delegate computer tasks to goal-oriented AI agents and automate multi-step workflows.'
$Topics = @(
  'ai-agent',
  'ai-agents',
  'desktop-agent',
  'computer-use',
  'computer-use-agent',
  'desktop-automation',
  'windows',
  'windows-automation',
  'agentic-ai',
  'task-automation',
  'ai-assistant',
  'electron',
  'open-source',
  'automation'
)

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  throw 'Install GitHub CLI from https://cli.github.com/'
}
gh auth status
if ($LASTEXITCODE -ne 0) { throw 'Run gh auth login first.' }

$ghArgs = @('repo', 'edit', $Repository, '--description', $Description, '--enable-issues', '--enable-discussions')
foreach ($topic in $Topics) { $ghArgs += @('--add-topic', $topic) }
gh @ghArgs
if ($LASTEXITCODE -ne 0) { throw 'GitHub repository settings could not be updated.' }

Write-Host "Repository metadata updated: https://github.com/$Repository" -ForegroundColor Green
