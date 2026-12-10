@echo off
setlocal
set "PATH=C:\Users\LOQ\tools\git\cmd;%PATH%"
set "LIVE=D:\Games\Larp\data\7952987A"
set "DEST=%~dp0"
if "%DEST:~-1%"=="\" set "DEST=%DEST:~0,-1%"
set "NOPAUSE=0"
if /i "%~1"=="--nopause" set "NOPAUSE=1"

if not exist "%LIVE%\saves" (
    echo Live save folder not found: %LIVE%
    if "%NOPAUSE%"=="0" pause
    exit /b 1
)

echo Syncing live saves from %LIVE% ...
robocopy "%LIVE%\saves" "%DEST%\saves" /MIR /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 (echo Failed to sync saves.& if "%NOPAUSE%"=="0" pause & exit /b 1)
robocopy "%LIVE%\storage" "%DEST%\storage" /MIR /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 (echo Failed to sync storage.& if "%NOPAUSE%"=="0" pause & exit /b 1)
if exist "%LIVE%\settings.ini" copy /y "%LIVE%\settings.ini" "%DEST%\settings.ini" >nul
if exist "%LIVE%\menu_style.ini" copy /y "%LIVE%\menu_style.ini" "%DEST%\menu_style.ini" >nul

powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_README::\r?$', 2; & ([scriptblock]::Create($s[1])) '%DEST%'"
if errorlevel 1 (echo Failed to update README.md.& if "%NOPAUSE%"=="0" pause & exit /b 1)

cd /d "%DEST%"
git add -A README.md saves/ storage/ settings.ini menu_style.ini backup-saves.cmd
if exist update-save-readme.ps1 git rm -f update-save-readme.ps1 >nul 2>&1
git diff --cached --quiet && (echo No save changes to back up.& if "%NOPAUSE%"=="0" pause & exit /b 0)
git commit -m "Save backup %DATE% %TIME%"
if errorlevel 1 (echo Git commit failed.& if "%NOPAUSE%"=="0" pause & exit /b 1)
git push origin main
if errorlevel 1 (echo Git push failed.& if "%NOPAUSE%"=="0" pause & exit /b 1)
echo.
echo Backup pushed to https://github.com/sizzlins/gta6-saves
if "%NOPAUSE%"=="0" pause
exit /b 0

::PS_README::
param([string]$dataDir)
$ErrorActionPreference = 'SilentlyContinue'
$saveRoot = Join-Path $dataDir "saves\0009000000000001\00000000-0000-0000-0000-00007952987a"

$rows = @()
Get-ChildItem $saveRoot -Directory | Sort-Object LastWriteTime -Descending | ForEach-Object {
    $dir = $_
    $slotId = ($dir.Name -split '~')[0]
    $ver = Get-ChildItem $dir.FullName -Directory | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if (-not $ver) { return }
    $files = Get-ChildItem $ver.FullName -File
    $sizeKB = [math]::Round(($files | Measure-Object Length -Sum).Sum / 1KB, 1)

    $label = $slotId
    $pctStr = ''
    $hdr = Join-Path $ver.FullName "0"
    if (Test-Path $hdr) {
        $bytes = [System.IO.File]::ReadAllBytes($hdr)
        # Exact ASAV header: UTF-16LE title at 0x28, f32 completion % at 0x158
        if ($bytes.Length -ge 0x160 -and $bytes[0] -eq 0x41 -and $bytes[1] -eq 0x53 -and $bytes[2] -eq 0x41 -and $bytes[3] -eq 0x56) {
            $end = 0x28
            while (($end + 1) -lt [Math]::Min($bytes.Length, 0x148) -and ($bytes[$end] -ne 0 -or $bytes[$end + 1] -ne 0)) {
                $end += 2
            }
            if ($end -gt 0x28) {
                $t = [System.Text.Encoding]::Unicode.GetString($bytes, 0x28, $end - 0x28).Trim()
                if ($t) { $label = $t }
            }
            $pct = [BitConverter]::ToSingle($bytes, 0x158)
            if (-not [Single]::IsNaN($pct) -and $pct -gt 0 -and $pct -le 100) {
                $pctStr = " ($([math]::Round($pct, 1))%)"
            }
        } else {
            $len = [Math]::Min($bytes.Length, 4096)
            $u16 = [System.Text.Encoding]::Unicode.GetString($bytes[0..($len - 1)])
            $m = [regex]::Match($u16, '(?:\(Autosave\)|Autosave\)|[A-Za-z])[A-Za-z0-9 :\-\''\(\),\.%]{3,60}')
            if ($m.Success) {
                $label = $m.Value.Trim() -replace '^Autosave\)', '(Autosave)'
            }
        }
    }

    $kind = if ($slotId -eq 'SARC0015') { 'Autosave' }
            elseif ($slotId -match '^SARC(\d+)$') { "Slot $([int]$matches[1] + 1)" }
            else { 'Profile' }

    $rows += [PSCustomObject]@{
        Kind    = $kind
        Mission = "$label$pctStr"
        Slot    = $slotId
        Version = $ver.Name
        SavedAt = $dir.LastWriteTime.ToString('yyyy-MM-dd HH:mm')
        SizeKB  = "$sizeKB KB"
    }
}

$md = @()
$md += '# GTA 6 Save Backups (`7952987A`)'
$md += ''
$md += "Last updated: $(Get-Date -Format 'yyyy-MM-dd HH:mm') (auto-generated from save headers; folder names kept intact for Xbox/LarpCity compatibility)."
$md += ''
$md += '| Slot | Mission / Label | Container | Rev | Saved At | Size |'
$md += '|---|---|---|---|---|---|'
foreach ($r in $rows) {
    $md += "| **$($r.Kind)** | **$($r.Mission)** | ``$($r.Slot)`` | ``$($r.Version)`` | $($r.SavedAt) | $($r.SizeKB) |"
}
$md += ''
$md += '> Keep both `saves/` and `storage/` together when restoring into `Larp\data\7952987A\`.'

Set-Content -Path (Join-Path $dataDir 'README.md') -Value ($md -join "`n") -Encoding UTF8
