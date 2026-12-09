$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ver = '0.171.0'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$lib = Join-Path $root 'lib\three'
$tmp = Join-Path $env:TEMP ('three_' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
$tgz = Join-Path $tmp 'three.tgz'
Write-Host "Downloading three.js $ver ..."
Invoke-WebRequest -UseBasicParsing -Uri "https://registry.npmjs.org/three/-/three-$ver.tgz" -OutFile $tgz
Write-Host 'Extracting ...'
tar -xzf $tgz -C $tmp
if (Test-Path $lib) { Remove-Item -Recurse -Force $lib }
New-Item -ItemType Directory -Force -Path (Join-Path $lib 'build') | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $lib 'examples') | Out-Null
Copy-Item (Join-Path $tmp 'package\build\*') (Join-Path $lib 'build') -Recurse -Force
Copy-Item (Join-Path $tmp 'package\examples\jsm') (Join-Path $lib 'examples\jsm') -Recurse -Force
Remove-Item -Recurse -Force $tmp
if (-not (Test-Path (Join-Path $lib 'build\three.module.js'))) { throw 'three.module.js missing after install' }
Write-Host 'Done. Three.js library installed.'
