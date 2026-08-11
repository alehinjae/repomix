param(
  [Parameter(Mandatory = $true)]
  [string]$ProjectPath,

  [ValidateSet('map', 'full')]
  [string]$Depth = 'map',

  [string]$Include
)

$ErrorActionPreference = 'Stop'

$resolvedProject = (Resolve-Path -LiteralPath $ProjectPath).Path
if (-not (Test-Path -LiteralPath $resolvedProject -PathType Container)) {
  throw "ProjectPath must be a directory: $resolvedProject"
}

$forkRoot = $env:REPOMIX_FORK_ROOT
if ([string]::IsNullOrWhiteSpace($forkRoot)) {
  $candidateRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..\..')).Path
  if (Test-Path -LiteralPath (Join-Path $candidateRoot 'bin\repomix.cjs')) {
    $forkRoot = $candidateRoot
  } else {
    $forkRoot = 'G:\Dev\repomix-injae'
  }
}

$repomixBin = Join-Path $forkRoot 'bin\repomix.cjs'
$repomixLib = Join-Path $forkRoot 'lib'
if (-not (Test-Path -LiteralPath $repomixBin) -or -not (Test-Path -LiteralPath $repomixLib)) {
  throw "Repomix fork is not built at $forkRoot. Run npm.cmd ci and npm.cmd run build there."
}

$safeConfig = (Resolve-Path (Join-Path $PSScriptRoot '..\assets\safe-repomix.config.json')).Path
$outputDir = Join-Path ([System.IO.Path]::GetTempPath()) 'repomix-leituras'
New-Item -ItemType Directory -Force -Path $outputDir | Out-Null

$projectName = Split-Path -Leaf $resolvedProject
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$outputPath = Join-Path $outputDir "$projectName-$stamp.xml"

$arguments = @(
  $repomixBin,
  $resolvedProject,
  '--config', $safeConfig,
  '--output', $outputPath,
  '--token-budget', '180000'
)

if ($Depth -eq 'map') {
  $arguments += '--compress'
}
if (-not [string]::IsNullOrWhiteSpace($Include)) {
  $arguments += @('--include', $Include)
}

& node @arguments
if ($LASTEXITCODE -ne 0) {
  throw "Repomix failed with exit code $LASTEXITCODE. Output may still exist at $outputPath."
}

Write-Output "OUTPUT=$outputPath"
