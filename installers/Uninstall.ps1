[CmdletBinding()]
param(
  [ValidateSet('Auto','Codex','Claude','Gemini','OpenCode')][string[]]$Agent = @('Auto'),
  [switch]$Apply,
  [string]$HomePath = $HOME,
  [switch]$IgnoreEnvironment
)
& (Join-Path $PSScriptRoot 'Manage.ps1') -Action 'Uninstall' @PSBoundParameters
