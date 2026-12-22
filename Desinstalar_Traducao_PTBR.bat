@echo off
chcp 65001 >nul
title Desinstalador da Traducao PT-BR - Five Memories Spent With You
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "$here = '%~dp0'.TrimEnd('\');" ^
  "$candidates = @($here, (Split-Path $here -Parent), 'C:\Program Files (x86)\Steam\steamapps\common\goto02');" ^
  "$steamPath = (Get-ItemProperty -Path 'HKCU:\Software\Valve\Steam' -ErrorAction SilentlyContinue).SteamPath;" ^
  "if ($steamPath) {" ^
  "  $libs = @($steamPath);" ^
  "  $vdf = Join-Path $steamPath 'steamapps\libraryfolders.vdf';" ^
  "  if (Test-Path $vdf) {" ^
  "    Select-String -Path $vdf -Pattern '\x22path\x22\s+\x22([^\x22]+)\x22' -AllMatches | ForEach-Object { $_.Matches | ForEach-Object { $libs += ($_.Groups[1].Value -replace '\\\\','\') } };" ^
  "  };" ^
  "  foreach ($lib in ($libs | Select-Object -Unique)) {" ^
  "    $candidates += (Join-Path $lib 'steamapps\common\goto02');" ^
  "    $candidates += (Join-Path $lib 'steamapps\common\The Quintessential Quintuplets - Five Memories Spent With You');" ^
  "  };" ^
  "};" ^
  "$gameDir = $null;" ^
  "foreach ($c in $candidates) {" ^
  "  if ($c -and (Test-Path (Join-Path $c 'winbackup_ptbr'))) { $gameDir = $c; break };" ^
  "};" ^
  "if (-not $gameDir) {" ^
  "  Write-Host 'Selecione a pasta do jogo onde a traducao foi instalada...' -ForegroundColor Yellow;" ^
  "  Add-Type -AssemblyName System.Windows.Forms;" ^
  "  $dlg = New-Object System.Windows.Forms.FolderBrowserDialog;" ^
  "  $dlg.Description = 'Selecione a pasta principal do jogo (com winbackup_ptbr)';" ^
  "  if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { $gameDir = $dlg.SelectedPath };" ^
  "};" ^
  "if (-not $gameDir -or -not (Test-Path (Join-Path $gameDir 'winbackup_ptbr'))) {" ^
  "  Write-Host 'ERRO: Pasta winbackup_ptbr nao encontrada nessa pasta.' -ForegroundColor Red;" ^
  "  pause; exit 1;" ^
  "};" ^
  "$dst = Join-Path $gameDir 'windata';" ^
  "$bkp = Join-Path $gameDir 'winbackup_ptbr';" ^
  "Get-ChildItem $bkp | ForEach-Object {" ^
  "  Copy-Item $_.FullName (Join-Path $dst $_.Name) -Force;" ^
  "  Write-Host ('  [Restaurado] ' + $_.Name) -ForegroundColor Green;" ^
  "};" ^
  "Write-Host '';" ^
  "Write-Host 'Arquivos originais restaurados com sucesso!' -ForegroundColor Green;" ^
  "pause"
