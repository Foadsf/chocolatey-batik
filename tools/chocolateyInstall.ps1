$ErrorActionPreference = 'Stop'

$packageName = 'ApacheBatik'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$batikVersion = '1.20'
$url = "https://dlcdn.apache.org/xmlgraphics/batik/binaries/batik-bin-$batikVersion.zip"
$checksum = '2557BE6C7C534FF266C7A5EF8FC15DA70F84F8C7D6B10DC65C31E4077403FCC1320F0923B06A0C21A86A296EB7C82A62C432B4C81E5841A48235D82742B0155D'

$packageArgs = @{
    packageName   = $packageName
    unzipLocation = $toolsDir
    url           = $url
    checksum      = $checksum
    checksumType  = 'sha512'
}

Install-ChocolateyZipPackage @packageArgs

$batikDir = Join-Path $toolsDir "batik-$batikVersion"
if (-not (Test-Path -LiteralPath $batikDir)) {
    throw "Expected extracted directory '$batikDir' not found."
}

$tools = @(
    'batik-rasterizer',
    'batik-slideshow',
    'batik-squiggle',
    'batik-svgpp',
    'batik-ttf2svg'
)

foreach ($tool in $tools) {
    $jarName = "$tool-$batikVersion.jar"
    $jarPath = Join-Path $batikDir $jarName
    if (Test-Path -LiteralPath $jarPath) {
        $batPath = Join-Path $toolsDir "$tool.bat"
        $batContent = "@echo off`r`njava -jar `"%~dp0batik-$batikVersion\$jarName`" %*`r`n"
        Set-Content -LiteralPath $batPath -Value $batContent -Encoding ASCII
        Install-BinFile -Name $tool -Path $batPath
    }
}

Write-Host "Apache Batik $batikVersion has been installed to $batikDir"
