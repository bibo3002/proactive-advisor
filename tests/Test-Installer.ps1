# Isolated smoke test. Run on Windows PowerShell 5.1 or 7. No network or agents.
$ErrorActionPreference = 'Stop'
$root = Join-Path ([IO.Path]::GetTempPath()) ('pa-test-' + [guid]::NewGuid().ToString('N'))
$manager = Join-Path $PSScriptRoot '../installers/Manage.ps1'
function Assert($condition,[string]$message) { if (!$condition) { throw $message } }
try {
  [void][IO.Directory]::CreateDirectory((Join-Path $root '.codex'))
  $path = Join-Path $root '.codex/AGENTS.md'
  $original = "Existing instructions`r`nKeep this text."
  [IO.File]::WriteAllText($path,$original,(New-Object System.Text.UTF8Encoding($true)))
  $hash = (Get-FileHash -LiteralPath $path).Hash
  $opts = @{Agent=@('Codex');HomePath=$root;IgnoreEnvironment=$true}
  & $manager -Action Install @opts
  Assert ((Get-FileHash -LiteralPath $path).Hash -eq $hash) 'Preview modified file'
  & $manager -Action Install @opts -Apply
  $installed = (Get-FileHash -LiteralPath $path).Hash
  Assert ($installed -ne $hash) 'Install did not modify file'
  & $manager -Action Install @opts -Apply
  Assert ((Get-FileHash -LiteralPath $path).Hash -eq $installed) 'Not idempotent'
  & $manager -Action Test @opts
  & $manager -Action Update @opts -Apply
  Assert ((Get-FileHash -LiteralPath $path).Hash -eq $installed) 'Same-version update changed file'
  & $manager -Action Uninstall @opts -Apply
  Assert ((Get-FileHash -LiteralPath $path).Hash -eq $hash) 'Original bytes not restored'
  & $manager -Action Install @opts -Apply
  [IO.File]::AppendAllText($path,'Outside block edit')
  & $manager -Action Uninstall @opts -Apply
  Assert ([IO.File]::ReadAllText($path) -ceq ($original+'Outside block edit')) 'Outside edit lost'
  & $manager -Action Install @opts -Apply
  $modified = [IO.File]::ReadAllText($path).Replace('standing working agreement','edited agreement')
  [IO.File]::WriteAllText($path,$modified)
  $before = (Get-FileHash -LiteralPath $path).Hash
  $rejected = $false
  try { & $manager -Action Uninstall @opts -Apply } catch { $rejected = $true }
  Assert ($rejected -and ((Get-FileHash -LiteralPath $path).Hash -eq $before)) 'Modified managed block not rejected'
  Write-Host 'PASS: isolated installer smoke tests.'
} finally { if (Test-Path -LiteralPath $root) { Remove-Item -LiteralPath $root -Recurse -Force } }
