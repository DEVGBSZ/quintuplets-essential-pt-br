@echo off
chcp 65001 >nul
title Instalador da Traducao PT-BR - Five Memories Spent With You
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "$here = '%~dp0'.TrimEnd('\');" ^
  "$src = Join-Path $here 'windata';" ^
  "if (-not (Test-Path $src)) { Write-Host 'ERRO: Pasta windata nao encontrada junto ao instalador!' -ForegroundColor Red; pause; exit 1 };" ^
  "$candidates = @($here, (Split-Path $here -Parent), 'C:\Program Files (x86)\Steam\steamapps\common\goto02');" ^
  "$dl = Join-Path $env:USERPROFILE 'Downloads';" ^
  "if (Test-Path $dl) { Get-ChildItem -Path $dl -Directory -Filter '*Quintessential*' -ErrorAction SilentlyContinue | ForEach-Object { $candidates += $_.FullName; $candidates += (Join-Path $_.FullName 'The.Quintessential.Quintuplets.Five.Memories.Spent.With.You') } };" ^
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
  "  if ($c -and ($c -ne $here) -and (Test-Path (Join-Path $c 'windata\scenario_body.bin'))) { $gameDir = $c; break };" ^
  "};" ^
  "if (-not $gameDir) {" ^
  "  Write-Host 'Pasta do jogo nao encontrada automaticamente. Selecione a pasta onde o jogo esta instalado...' -ForegroundColor Yellow;" ^
  "  Add-Type -AssemblyName System.Windows.Forms;" ^
  "  $dlg = New-Object System.Windows.Forms.FolderBrowserDialog;" ^
  "  $dlg.Description = 'Selecione a pasta principal do jogo (onde fica a pasta windata e o .exe)';" ^
  "  if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) { $gameDir = $dlg.SelectedPath };" ^
  "};" ^
  "if (-not $gameDir -or -not (Test-Path (Join-Path $gameDir 'windata'))) {" ^
  "  Write-Host 'ERRO: Pasta invalida! A pasta escolhida precisa conter a subpasta windata.' -ForegroundColor Red;" ^
  "  pause; exit 1;" ^
  "};" ^
  "Write-Host ('Pasta do jogo encontrada: ' + $gameDir) -ForegroundColor Cyan;" ^
  "$dst = Join-Path $gameDir 'windata';" ^
  "$bkp = Join-Path $gameDir 'winbackup_ptbr';" ^
  "if (-not (Test-Path $bkp)) { New-Item -ItemType Directory -Path $bkp | Out-Null };" ^
  "$files = @('config_body.bin','config_info.psb.m','motion_body.bin','motion_info.psb.m','scenario_body.bin','scenario_info.psb.m');" ^
  "foreach ($f in $files) {" ^
  "  $orig = Join-Path $dst $f;" ^
  "  $bkpFile = Join-Path $bkp $f;" ^
  "  if ((Test-Path $orig) -and -not (Test-Path $bkpFile)) { Copy-Item $orig $bkpFile };" ^
  "  Copy-Item (Join-Path $src $f) $orig -Force;" ^
  "  Write-Host ('  [OK] ' + $f) -ForegroundColor Green;" ^
  "};" ^
  "Write-Host '';" ^
  "Write-Host '============================================================' -ForegroundColor Green;" ^
  "Write-Host ' Traducao PT-BR instalada com sucesso!' -ForegroundColor Green;" ^
  "Write-Host ' Backup dos arquivos originais salvo em: winbackup_ptbr' -ForegroundColor Gray;" ^
  "Write-Host ' IMPORTANTE: No menu do jogo, deixe o idioma em English.' -ForegroundColor Yellow;" ^
  "Write-Host '============================================================' -ForegroundColor Green;" ^
  "pause"
