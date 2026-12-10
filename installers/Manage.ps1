# Requires Windows PowerShell 5.1 or PowerShell 7. No elevation or network needed.
[CmdletBinding()]
param(
  [ValidateSet('Install','Update','Uninstall','Test')][string]$Action = 'Install',
  [ValidateSet('Auto','Codex','Claude','Gemini','OpenCode')][string[]]$Agent = @('Auto'),
  [switch]$Apply,
  [string]$HomePath = $HOME,
  [switch]$IgnoreEnvironment
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
$utf8 = New-Object System.Text.UTF8Encoding($false,$true)
$utf8Bom = New-Object System.Text.UTF8Encoding($true,$true)
$core = $utf8.GetString([IO.File]::ReadAllBytes((Join-Path $PSScriptRoot '../core/AGENTS.md'))).TrimEnd([char[]]@("`r","`n"))
$begin = '<!-- PROACTIVE-ADVISOR:BEGIN sha256='
$end = '<!-- PROACTIVE-ADVISOR:END -->'
$pattern = '(?s)\r?\n\r?\n<!-- PROACTIVE-ADVISOR:BEGIN sha256=([0-9a-f]{64}) -->\r?\n(.*?)\r?\n<!-- PROACTIVE-ADVISOR:END -->\r?\n'
function Get-Hash([string]$Text) {
  $sha = [Security.Cryptography.SHA256]::Create()
  try { return ([BitConverter]::ToString($sha.ComputeHash($utf8.GetBytes(($Text -replace "`r`n","`n"))))).Replace('-','').ToLowerInvariant() }
  finally { $sha.Dispose() }
}
function Resolve-Config([string]$Variable,[string]$Default) {
  $value = [Environment]::GetEnvironmentVariable($Variable)
  if (!$IgnoreEnvironment -and ![string]::IsNullOrWhiteSpace($value)) {
    if (![IO.Path]::IsPathRooted($value)) { throw "$Variable must be an absolute path." }
    return $value
  }
  return (Join-Path $HomePath $Default)
}
function Read-Text([string]$Path) {
  if (!(Test-Path -LiteralPath $Path)) { return [pscustomobject]@{Text='';Exists=$false;Bom=$false;BytesHash=''} }
  $item = Get-Item -LiteralPath $Path -Force
  if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw "Not a regular file: $Path" }
  $bytes = [IO.File]::ReadAllBytes($Path)
  $bom = $bytes.Length -ge 3 -and $bytes[0] -eq 239 -and $bytes[1] -eq 187 -and $bytes[2] -eq 191
  $offset = if ($bom) {3} else {0}
  $text = $utf8.GetString($bytes,$offset,$bytes.Length-$offset)
  $sha = [Security.Cryptography.SHA256]::Create()
  try { $bytesHash = ([BitConverter]::ToString($sha.ComputeHash($bytes))).Replace('-','') } finally { $sha.Dispose() }
  if ($text.Contains([char]0)) { throw "Unsupported encoding or binary file: $Path" }
  return [pscustomobject]@{Text=$text;Exists=$true;Bom=$bom;BytesHash=$bytesHash}
}
function Write-Text([string]$Path,[string]$Text,$Original) {
  $parent = Split-Path -Parent $Path
  [void][IO.Directory]::CreateDirectory($parent)
  $temp = Join-Path $parent ('.proactive-advisor-' + [guid]::NewGuid().ToString('N') + '.tmp')
  $backup = $Path + '.proactive-advisor-' + [guid]::NewGuid().ToString('N') + '.bak'
  try {
    $encoding = if ($Original.Bom) {$utf8Bom} else {$utf8}
    [IO.File]::WriteAllText($temp,$Text,$encoding)
    if ($Original.Exists) {
      if ((Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash -ne $Original.BytesHash) { throw "File changed during operation: $Path" }
      [IO.File]::Replace($temp,$Path,$backup)
      Write-Host "  Backup: $backup"
    } else {
      [IO.File]::Move($temp,$Path)
    }
  } finally { if ([IO.File]::Exists($temp)) { [IO.File]::Delete($temp) } }
}
$codex = Resolve-Config 'CODEX_HOME' '.codex'
$claude = Resolve-Config 'CLAUDE_CONFIG_DIR' '.claude'
$gemini = Join-Path $HomePath '.gemini'
$xdg = Resolve-Config 'XDG_CONFIG_HOME' '.config'
$oc = Join-Path $xdg 'opencode'
# OpenCode default is ~/.config/opencode; non-default XDG paths are a best-effort option.
$override = Join-Path $codex 'AGENTS.override.md'
$normal = Join-Path $codex 'AGENTS.md'
$activeCodex = $normal
if (Test-Path -LiteralPath $override) {
  $ov = Read-Text $override
  if (![string]::IsNullOrWhiteSpace($ov.Text)) { $activeCodex = $override }
}
$targets = @(
  [pscustomobject]@{Name='Codex';Dir=$codex;Command='codex';Path=$activeCodex},
  [pscustomobject]@{Name='Claude';Dir=$claude;Command='claude';Path=(Join-Path $claude 'CLAUDE.md')},
  [pscustomobject]@{Name='Gemini';Dir=$gemini;Command='gemini';Path=(Join-Path $gemini 'GEMINI.md')},
  [pscustomobject]@{Name='OpenCode';Dir=$oc;Command='opencode';Path=(Join-Path $oc 'AGENTS.md')}
)
if ($Agent -contains 'Auto') {
  if ($Agent.Count -gt 1) { throw 'Use Auto alone or select explicit agents.' }
  $targets = @($targets | Where-Object { (Test-Path -LiteralPath $_.Dir) -or (Get-Command $_.Command -ErrorAction SilentlyContinue) })
} else { $targets = @($targets | Where-Object { $Agent -contains $_.Name }) }
if ($Action -eq 'Uninstall' -and @($targets | Where-Object Name -eq 'Codex').Count -gt 0) {
  $other = if ($activeCodex -eq $normal) {$override} else {$normal}
  if (Test-Path -LiteralPath $other) { $targets += [pscustomobject]@{Name='Codex (other file)';Dir=$codex;Command='codex';Path=$other} }
}
if ($targets.Count -eq 0) { Write-Host 'No matching agent detected. Select -Agent explicitly if needed.'; return }
$failed = 0
foreach ($t in $targets) {
  try {
    $path = $t.Path
    $original = Read-Text $path
    $text = $original.Text
    $matchesFound = [regex]::Matches($text,$pattern)
    $starts = [regex]::Matches($text,[regex]::Escape('<!-- PROACTIVE-ADVISOR:BEGIN')).Count
    $ends = [regex]::Matches($text,[regex]::Escape($end)).Count
    if ($starts -ne $ends -or $starts -ne $matchesFound.Count -or $starts -gt 1) { throw 'Malformed or duplicate managed block; manual review required.' }
    $hasBlock = $starts -eq 1
    $match = if ($hasBlock) {$matchesFound[0]} else {$null}
    if ($hasBlock -and (Get-Hash $match.Groups[2].Value) -ne $match.Groups[1].Value) { throw 'Managed block edited; manual review required.' }
    $current = $hasBlock -and ((Get-Hash $match.Groups[2].Value) -eq (Get-Hash $core))
    $block = "`n`n$begin$(Get-Hash $core) -->`n$core`n$end`n"
    $newText = $text
    $status = 'No change'
    switch ($Action) {
      'Install' { if (!$hasBlock) {$newText=$text+$block; $status='Append managed block'} elseif (!$current) {throw 'Different version installed; use Update.'} else {$status='Already current'} }
      'Update' { if (!$hasBlock) {throw 'No installed block; use Install.'} elseif (!$current) {$newText=$text.Remove($match.Index,$match.Length).Insert($match.Index,$block);$status='Replace managed block'} else {$status='Already current'} }
      'Uninstall' { if ($hasBlock) {$newText=$text.Remove($match.Index,$match.Length);$status='Remove managed block'} else {$status='No managed block'} }
      'Test' { if (!$current) {throw 'Current managed block not found.'} else {$status='Content verified (not runtime activation)'} }
    }
    Write-Host "$($t.Name): $status -- $path"
    if ($Apply -and $Action -ne 'Test' -and $newText -cne $text) { Write-Text $path $newText $original }
  } catch { $failed++; Write-Warning "$($t.Name): $($_.Exception.Message)" }
}
if (!$Apply -and $Action -ne 'Test') { Write-Host 'PREVIEW ONLY. Rerun with -Apply to write changes.' }
if ($failed -gt 0) { throw "$failed target(s) require attention. Other targets may have succeeded." }
