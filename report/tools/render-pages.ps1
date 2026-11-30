#Requires -Version 5.1
<#
.SYNOPSIS
    Renders every page of a built PDF to PNG for page-by-page visual inspection
    (BOOK Prompt B2, gate G6, qa-img / qa-BiDi). Output: report/build/pages/<target>-<n>.png
.EXAMPLE
    powershell -NoProfile -File tools/render-pages.ps1 -Target typography-test -Dpi 70
#>
param(
    [ValidateSet('main', 'typography-test')] [string] $Target = 'main',
    [ValidateRange(30, 300)] [int] $Dpi = 70
)
$ErrorActionPreference = 'Stop'
$Report = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$pdf = Join-Path $Report "build\$Target.pdf"
if (-not (Test-Path -LiteralPath $pdf)) { Write-Host "No $pdf - run tools/build.ps1 first."; exit 2 }
# pdftoppm cannot open paths with Hebrew letters on Windows, so work in an ASCII temp folder.
$tmp = Join-Path ([IO.Path]::GetTempPath()) "sentinel-pages\$Target-$PID"   # one folder per process (F-004)
if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force }
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
Copy-Item -LiteralPath $pdf -Destination (Join-Path $tmp 'in.pdf')
Push-Location -LiteralPath $tmp
try { & pdftoppm -r $Dpi -png in.pdf $Target; if ($LASTEXITCODE -ne 0) { exit 2 } } finally { Pop-Location }
$dest = Join-Path $Report 'build\pages'
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Get-ChildItem -LiteralPath $dest -Filter "$Target-*.png" | Remove-Item -Force
$n = 0
Get-ChildItem -LiteralPath $tmp -Filter "$Target-*.png" | ForEach-Object { Copy-Item -LiteralPath $_.FullName -Destination $dest; $n++ }
Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue   # F-028
Write-Host "RENDERED $n page(s) of $Target at $Dpi dpi -> build/pages/"
