# Kiro Store ReShade Launcher - Remote Bootstrapper (for irm <URL> | iex)
# Replace $ZipUrl below with the direct download link to your KiroStoreReShade.zip (e.g. GitHub Release asset).

$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$ZipUrl = 'https://github.com/songabsobaedd-lab/kiro-store-/releases/download/v2.0/KiroStoreReShade.zip'

if ($ZipUrl -eq 'PUT_YOUR_DIRECT_ZIP_URL_HERE') {
  Write-Host '[!] Please edit start.ps1 and replace $ZipUrl with your KiroStoreReShade.zip download URL.' -ForegroundColor Yellow
  return
}

$WorkDir = Join-Path $env:TEMP 'KiroStoreReShade'
$ZipPath = Join-Path $env:TEMP 'KiroStoreReShade.zip'

Write-Host '  [Kiro Store] Downloading launcher package...' -ForegroundColor Cyan
if (Test-Path -LiteralPath $WorkDir) {
  Remove-Item -LiteralPath $WorkDir -Recurse -Force -ErrorAction SilentlyContinue
}
if (Test-Path -LiteralPath $ZipPath) {
  Remove-Item -LiteralPath $ZipPath -Force -ErrorAction SilentlyContinue
}

Invoke-WebRequest -Uri $ZipUrl -OutFile $ZipPath -UseBasicParsing -TimeoutSec 120
Expand-Archive -LiteralPath $ZipPath -DestinationPath $WorkDir -Force
Remove-Item -LiteralPath $ZipPath -Force -ErrorAction SilentlyContinue

$Launcher = Get-ChildItem -LiteralPath $WorkDir -Recurse -Filter 'launcher.ps1' | Select-Object -First 1
if (-not $Launcher) {
  Write-Host '[X] launcher.ps1 not found inside downloaded package.' -ForegroundColor Red
  return
}

Write-Host '  [Kiro Store] Launching UI window...' -ForegroundColor Green
Start-Process powershell.exe -ArgumentList @(
  '-STA',
  '-NoProfile',
  '-ExecutionPolicy', 'Bypass',
  '-File', "`"$($Launcher.FullName)`""
)
