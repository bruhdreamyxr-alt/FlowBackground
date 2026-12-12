$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$src = Join-Path $here 'panel-extension'
$bundle = 'com.antho.flowbg.panel'
$dest = Join-Path $env:APPDATA ("Adobe\CEP\extensions\$bundle")

if (-not (Test-Path (Join-Path $src 'CSXS\manifest.xml'))) {
  throw "panel-extension is missing or incomplete: $src"
}

New-Item -ItemType Directory -Path (Split-Path $dest -Parent) -Force | Out-Null
Set-Content -Path (Join-Path $src '.flowbg-dev') -Value 'developer workspace' -Encoding ASCII

if (Test-Path $dest) {
  $item = Get-Item -LiteralPath $dest -Force
  if ($item.LinkType -eq 'Junction' -or $item.LinkType -eq 'SymbolicLink') {
    cmd.exe /d /c "rmdir `"$dest`"" | Out-Null
  } elseif ($item.PSIsContainer) {
    Remove-Item -LiteralPath $dest -Recurse -Force
  } else {
    Remove-Item -LiteralPath $dest -Force
  }
}

$result = cmd.exe /d /c "mklink /J `"$dest`" `"$src`""
if ($LASTEXITCODE -ne 0) {
  throw "Could not link the developer panel into CEP: $result"
}

Write-Host ''
Write-Host '  Developer reload is ready' -ForegroundColor Green
Write-Host "  CEP points to: $src" -ForegroundColor DarkGray
Write-Host ''
Write-Host '  Keep After Effects open.' -ForegroundColor Cyan
Write-Host '  Edit the panel files, then right-click "Flow background" and choose' -ForegroundColor White
Write-Host '  "Reload extension" to see the change.' -ForegroundColor White