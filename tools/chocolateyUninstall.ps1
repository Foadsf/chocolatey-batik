$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$tools = @(
    'batik-rasterizer',
    'batik-slideshow',
    'batik-squiggle',
    'batik-svgpp',
    'batik-ttf2svg'
)

foreach ($tool in $tools) {
    Uninstall-BinFile -Name $tool
    $batPath = Join-Path $toolsDir "$tool.bat"
    if (Test-Path -LiteralPath $batPath) {
        Remove-Item -LiteralPath $batPath -Force -ErrorAction SilentlyContinue
    }
}

Get-ChildItem -Path $toolsDir -Directory -Filter 'batik-*' -ErrorAction SilentlyContinue |
    Remove-Item -Recurse -Force -ErrorAction SilentlyContinue

Write-Host 'Apache Batik has been uninstalled.'
