@echo off
setlocal
set "PATH=C:\Users\LOQ\tools\git\cmd;%PATH%"
set "LIVE=D:\Games\Larp\data\7952987A"
set "DEST=%~dp0"
if "%DEST:~-1%"=="\" set "DEST=%DEST:~0,-1%"
set "VLIVE=C:\Games\Vodka\data\7952987A"
set "VDEST=%DEST%\vodka"
if defined DARNER_DATA_DIR (
    set "DLIVE=%DARNER_DATA_DIR%\7952987A"
) else if defined DARNER_HOME (
    set "DLIVE=%DARNER_HOME%\data\7952987A"
) else (
    set "DLIVE=%LOCALAPPDATA%\darner\data\7952987A"
)
set "DDEST=%DEST%\darner"
set "TLIVE=%LOCALAPPDATA%\larp\data\7952987A"
set "TDEST=%DEST%\tequila"
set "LPHOTOS=%USERPROFILE%\Pictures\GTA6-Photos-LarpCity"
set "VPHOTOS=%USERPROFILE%\Pictures\GTA6-Photos-VODKA"
set "DPHOTOS=%USERPROFILE%\Pictures\GTA6-Photos-Darner"
set "TPHOTOS=%USERPROFILE%\Pictures\GTA6-Photos-Tequila"
set "NOPAUSE=0"
if /i "%~1"=="--nopause" set "NOPAUSE=1"

if not exist "%LIVE%\saves" (
    echo Live save folder not found: %LIVE%
    if "%NOPAUSE%"=="0" pause
    exit /b 1
)

echo Checking for overwritten manual saves to archive ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode archive -LiveDir '%LIVE%' -DestDir '%DEST%'"
if errorlevel 1 (echo Failed to archive overwritten saves; aborting before sync.& if "%NOPAUSE%"=="0" pause & exit /b 1)

echo Syncing live saves from %LIVE% ...
robocopy "%LIVE%\saves" "%DEST%\saves" /MIR /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 (echo Failed to sync saves.& if "%NOPAUSE%"=="0" pause & exit /b 1)
robocopy "%LIVE%\storage" "%DEST%\storage" /MIR /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 (echo Failed to sync storage.& if "%NOPAUSE%"=="0" pause & exit /b 1)
if exist "%LIVE%\settings.ini" copy /y "%LIVE%\settings.ini" "%DEST%\settings.ini" >nul
if exist "%LIVE%\menu_style.ini" copy /y "%LIVE%\menu_style.ini" "%DEST%\menu_style.ini" >nul

if exist "%VLIVE%\saves" (
    echo Checking for overwritten Vodka manual saves to archive ...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode archive -LiveDir '%VLIVE%' -DestDir '%VDEST%' -Label 'Vodka'"
    if errorlevel 1 (echo Failed to archive overwritten Vodka saves.& if "%NOPAUSE%"=="0" pause & exit /b 1)
    echo Syncing Vodka saves from %VLIVE% ...
    robocopy "%VLIVE%\saves" "%VDEST%\saves" /MIR /NFL /NDL /NJH /NJS /NP >nul
    if errorlevel 8 (echo Failed to sync Vodka saves.& if "%NOPAUSE%"=="0" pause & exit /b 1)
    if exist "%VLIVE%\storage" robocopy "%VLIVE%\storage" "%VDEST%\storage" /MIR /NFL /NDL /NJH /NJS /NP >nul
    if exist "%VLIVE%\settings.ini" copy /y "%VLIVE%\settings.ini" "%VDEST%\settings.ini" >nul
    if exist "%VLIVE%\menu_style.ini" copy /y "%VLIVE%\menu_style.ini" "%VDEST%\menu_style.ini" >nul
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode readme -LiveDir '%VLIVE%' -DestDir '%VDEST%' -Label 'Vodka'"
    if errorlevel 1 (echo Failed to update Vodka README.md.& if "%NOPAUSE%"=="0" pause & exit /b 1)
) else (
    echo Vodka save folder not found, skipping: %VLIVE%
)

if exist "%DLIVE%\saves" (
    echo Checking for overwritten Darner manual saves to archive ...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode archive -LiveDir '%DLIVE%' -DestDir '%DDEST%' -Label 'Darner'"
    if errorlevel 1 (echo Failed to archive overwritten Darner saves.& if "%NOPAUSE%"=="0" pause & exit /b 1)
    echo Syncing Darner saves from %DLIVE% ...
    robocopy "%DLIVE%\saves" "%DDEST%\saves" /MIR /NFL /NDL /NJH /NJS /NP >nul
    if errorlevel 8 (echo Failed to sync Darner saves.& if "%NOPAUSE%"=="0" pause & exit /b 1)
    if exist "%DLIVE%\storage" robocopy "%DLIVE%\storage" "%DDEST%\storage" /MIR /NFL /NDL /NJH /NJS /NP >nul
    if exist "%DLIVE%\settings.ini" copy /y "%DLIVE%\settings.ini" "%DDEST%\settings.ini" >nul
    if exist "%DLIVE%\menu_style.ini" copy /y "%DLIVE%\menu_style.ini" "%DDEST%\menu_style.ini" >nul
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode readme -LiveDir '%DLIVE%' -DestDir '%DDEST%' -Label 'Darner'"
    if errorlevel 1 (echo Failed to update Darner README.md.& if "%NOPAUSE%"=="0" pause & exit /b 1)
) else (
    echo Darner save folder not found, skipping: %DLIVE%
)

if exist "%TLIVE%\saves" (
    echo Checking for overwritten Tequila manual saves to archive ...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode archive -LiveDir '%TLIVE%' -DestDir '%TDEST%' -Label 'Tequila'"
    if errorlevel 1 (echo Failed to archive overwritten Tequila saves.& if "%NOPAUSE%"=="0" pause & exit /b 1)
    echo Syncing Tequila saves from %TLIVE% ...
    robocopy "%TLIVE%\saves" "%TDEST%\saves" /MIR /NFL /NDL /NJH /NJS /NP >nul
    if errorlevel 8 (echo Failed to sync Tequila saves.& if "%NOPAUSE%"=="0" pause & exit /b 1)
    if exist "%TLIVE%\storage" robocopy "%TLIVE%\storage" "%TDEST%\storage" /MIR /NFL /NDL /NJH /NJS /NP >nul
    if exist "%TLIVE%\settings.ini" copy /y "%TLIVE%\settings.ini" "%TDEST%\settings.ini" >nul
    if exist "%TLIVE%\menu_style.ini" copy /y "%TLIVE%\menu_style.ini" "%TDEST%\menu_style.ini" >nul
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode readme -LiveDir '%TLIVE%' -DestDir '%TDEST%' -Label 'Tequila'"
    if errorlevel 1 (echo Failed to update Tequila README.md.& if "%NOPAUSE%"=="0" pause & exit /b 1)
) else (
    echo Tequila save folder not found, skipping: %TLIVE%
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode readme -LiveDir '%LIVE%' -DestDir '%DEST%'"
if errorlevel 1 (echo Failed to update README.md.& if "%NOPAUSE%"=="0" pause & exit /b 1)

if exist "%LIVE%\storage" (
    echo Exporting new LarpCity camera photos ...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode photos -LiveDir '%LIVE%' -DestDir '%LPHOTOS%'"
    if errorlevel 1 echo Warning: LarpCity camera photo export failed; existing photos will still be backed up.
)
if exist "%VLIVE%\storage" (
    echo Exporting new Vodka camera photos ...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode photos -LiveDir '%VLIVE%' -DestDir '%VPHOTOS%'"
    if errorlevel 1 echo Warning: Vodka camera photo export failed; existing photos will still be backed up.
)
if exist "%DLIVE%\storage" (
    echo Exporting new Darner camera photos ...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode photos -LiveDir '%DLIVE%' -DestDir '%DPHOTOS%'"
    if errorlevel 1 echo Warning: Darner camera photo export failed; existing photos will still be backed up.
)
if exist "%TLIVE%\storage" (
    echo Exporting new Tequila camera photos ...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$s = (Get-Content -Raw -LiteralPath '%~f0') -split '(?m)^::PS_SCRIPT::\r?$', 2; & ([scriptblock]::Create($s[1])) -Mode photos -LiveDir '%TLIVE%' -DestDir '%TPHOTOS%'"
    if errorlevel 1 echo Warning: Tequila camera photo export failed; existing photos will still be backed up.
)

if exist "%LPHOTOS%" (
    echo Syncing LarpCity camera photos ...
    if not exist "%DEST%\photos\LarpCity" mkdir "%DEST%\photos\LarpCity"
    robocopy "%LPHOTOS%" "%DEST%\photos\LarpCity" /E /NFL /NDL /NJH /NJS /NP >nul
    if errorlevel 8 (echo Failed to sync LarpCity camera photos.& if "%NOPAUSE%"=="0" pause & exit /b 1)
) else (
    echo LarpCity camera photos folder not found, skipping
)

if exist "%VPHOTOS%" (
    echo Syncing Vodka camera photos ...
    if not exist "%DEST%\photos\Vodka" mkdir "%DEST%\photos\Vodka"
    robocopy "%VPHOTOS%" "%DEST%\photos\Vodka" /E /NFL /NDL /NJH /NJS /NP >nul
    if errorlevel 8 (echo Failed to sync Vodka camera photos.& if "%NOPAUSE%"=="0" pause & exit /b 1)
) else (
    echo Vodka camera photos folder not found, skipping
)

if exist "%DPHOTOS%" (
    echo Syncing Darner camera photos ...
    if not exist "%DEST%\photos\Darner" mkdir "%DEST%\photos\Darner"
    robocopy "%DPHOTOS%" "%DEST%\photos\Darner" /E /NFL /NDL /NJH /NJS /NP >nul
    if errorlevel 8 (echo Failed to sync Darner camera photos.& if "%NOPAUSE%"=="0" pause & exit /b 1)
) else (
    echo Darner camera photos folder not found, skipping
)

if exist "%TPHOTOS%" (
    echo Syncing Tequila camera photos ...
    if not exist "%DEST%\photos\Tequila" mkdir "%DEST%\photos\Tequila"
    robocopy "%TPHOTOS%" "%DEST%\photos\Tequila" /E /NFL /NDL /NJH /NJS /NP >nul
    if errorlevel 8 (echo Failed to sync Tequila camera photos.& if "%NOPAUSE%"=="0" pause & exit /b 1)
) else (
    echo Tequila camera photos folder not found, skipping
)

cd /d "%DEST%"
git add -A README.md saves/ storage/ settings.ini menu_style.ini vodka/ backup-saves.cmd
if exist darner git add -A darner/
if exist tequila git add -A tequila/
if exist playthrough-1 git add -A playthrough-1/
if exist archive git add -A archive/
if exist photos git add -A photos/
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

::PS_SCRIPT::
param(
    [ValidateSet('archive', 'readme', 'photos')][string]$Mode,
    [string]$LiveDir,
    [string]$DestDir,
    [string]$Label = 'Larp'
)
$ErrorActionPreference = 'Stop'
$saveRel = "saves\0009000000000001\00000000-0000-0000-0000-00007952987a"
$destSaveRoot = Join-Path $DestDir $saveRel
$liveSaveRoot = Join-Path $LiveDir $saveRel
$archiveRoot  = Join-Path $DestDir "archive"

if ($Mode -eq 'photos') {
    $storage = Join-Path $LiveDir 'storage'
    if (-not (Test-Path -LiteralPath $storage)) { return }
    if (-not (Test-Path -LiteralPath $DestDir)) {
        New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
    }
    $existing = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($photo in (Get-ChildItem -LiteralPath $DestDir -File -ErrorAction SilentlyContinue)) {
        $base = [System.IO.Path]::GetFileNameWithoutExtension($photo.Name)
        $id = $base.Substring($base.LastIndexOf('-') + 1)
        [void]$existing.Add($id)
    }
    $exported = 0
    $skipped = 0
    foreach ($f in (Get-ChildItem -LiteralPath $storage -File -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '^GA41[12]_\d+$' })) {
        if ($existing.Contains($f.Name)) { continue }
        $out = Join-Path $DestDir ($f.LastWriteTime.ToString('yyyy-MM-dd_HHmmss') + '-' + $f.Name + '.jpg')
        try {
            $bytes = [System.IO.File]::ReadAllBytes($f.FullName)
            $start = -1
            for ($i = 0; $i -lt $bytes.Length - 2; $i++) {
                if ($bytes[$i] -eq 0xFF -and $bytes[$i + 1] -eq 0xD8 -and $bytes[$i + 2] -eq 0xFF) { $start = $i; break }
            }
            if ($start -lt 0) { Write-Output "Skipped photo $($f.Name): no JPEG start"; $skipped++; continue }
            $end = -1
            for ($i = $bytes.Length - 2; $i -gt $start; $i--) {
                if ($bytes[$i] -eq 0xFF -and $bytes[$i + 1] -eq 0xD9) { $end = $i; break }
            }
            if ($end -le $start) { Write-Output "Skipped photo $($f.Name): no JPEG end"; $skipped++; continue }
            $len = $end + 2 - $start
            $jpeg = New-Object byte[] $len
            [Array]::Copy($bytes, $start, $jpeg, 0, $len)
            $tmp = $out + '.tmp'
            [System.IO.File]::WriteAllBytes($tmp, $jpeg)
            Move-Item -LiteralPath $tmp -Destination $out -Force
            [void]$existing.Add($f.Name)
            $exported++
        } catch {
            Write-Output "Skipped photo $($f.Name): $($_.Exception.Message)"
            $skipped++
        }
    }
    if ($exported -gt 0) { Write-Output "Exported $exported new camera photo(s) to $DestDir" }
    if ($skipped -gt 0) { exit 1 }
    return
}

function Get-LatestVerDir([string]$slotPath) {
    Get-ChildItem -LiteralPath $slotPath -Directory | Sort-Object LastWriteTime -Descending | Select-Object -First 1
}

function Get-SaveDigest([string]$verPath) {
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try {
        $targets = @('0', '1') | ForEach-Object { Join-Path $verPath $_ } | Where-Object { Test-Path -LiteralPath $_ }
        if ($targets.Count -eq 0) {
            $targets = (Get-ChildItem -LiteralPath $verPath -File | Sort-Object Name | ForEach-Object { $_.FullName })
        }
        $ms = New-Object System.IO.MemoryStream
        foreach ($p in $targets) {
            $nameBytes = [System.Text.Encoding]::UTF8.GetBytes((Split-Path -Leaf $p) + "`0")
            $ms.Write($nameBytes, 0, $nameBytes.Length)
            $data = [System.IO.File]::ReadAllBytes($p)
            $ms.Write($data, 0, $data.Length)
        }
        return ([BitConverter]::ToString($sha.ComputeHash($ms.ToArray())) -replace '-', '')
    } finally {
        $sha.Dispose()
    }
}

function Read-SaveMeta([System.IO.DirectoryInfo]$dir) {
    $slotId = ($dir.Name -split '~')[0]
    $ver = Get-LatestVerDir $dir.FullName
    if (-not $ver) { return $null }
    $files = Get-ChildItem -LiteralPath $ver.FullName -File
    $sizeKB = [math]::Round(($files | Measure-Object Length -Sum).Sum / 1KB, 1)

    $label = $slotId
    $pctStr = ''
    $savedTime = $dir.LastWriteTime
    $hdr = Join-Path $ver.FullName "0"
    if (Test-Path -LiteralPath $hdr) {
        $savedTime = (Get-Item -LiteralPath $hdr).LastWriteTime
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

    [PSCustomObject]@{
        Kind       = $kind
        Label      = $label
        Mission    = "$label$pctStr"
        Slot       = $slotId
        Version    = $ver.Name
        SavedAt    = $savedTime.ToString('yyyy-MM-dd HH:mm')
        SavedAtRaw = $savedTime
        SizeKB     = "$sizeKB KB"
    }
}

if ($Mode -eq 'archive') {
    if (-not (Test-Path -LiteralPath $destSaveRoot)) { return }

    $archivedDigests = New-Object 'System.Collections.Generic.HashSet[string]'
    if (Test-Path -LiteralPath $archiveRoot) {
        foreach ($entry in (Get-ChildItem -LiteralPath $archiveRoot -Directory)) {
            foreach ($slotDir in (Get-ChildItem -LiteralPath $entry.FullName -Directory)) {
                $v = Get-LatestVerDir $slotDir.FullName
                if ($v) { [void]$archivedDigests.Add((Get-SaveDigest $v.FullName)) }
            }
        }
    }

    foreach ($destSlot in (Get-ChildItem -LiteralPath $destSaveRoot -Directory)) {
        $slotId = ($destSlot.Name -split '~')[0]
        if ($slotId -notmatch '^SARC(\d+)$' -or $slotId -eq 'SARC0015') { continue }

        $destVer = Get-LatestVerDir $destSlot.FullName
        if (-not $destVer) { continue }
        $destDigest = Get-SaveDigest $destVer.FullName

        $liveSlot = if (Test-Path -LiteralPath $liveSaveRoot) {
            Get-ChildItem -LiteralPath $liveSaveRoot -Directory | Where-Object { ($_.Name -split '~')[0] -eq $slotId } | Select-Object -First 1
        }
        $sameAsLive = $false
        if ($liveSlot) {
            $liveVer = Get-LatestVerDir $liveSlot.FullName
            if ($liveVer -and (Get-SaveDigest $liveVer.FullName) -eq $destDigest) {
                $sameAsLive = $true
            }
        }
        if ($sameAsLive -or $archivedDigests.Contains($destDigest)) { continue }

        $meta = Read-SaveMeta $destSlot
        if (-not $meta) { continue }
        $slug = ($meta.Label -replace '[^A-Za-z0-9]+', '-').Trim('-')
        if (-not $slug) { $slug = 'save' }
        $baseName = "$($meta.SavedAtRaw.ToString('yyyy-MM-dd_HHmm'))_${slotId}_$($meta.Version)_$slug"
        $folderName = $baseName
        $n = 2
        while (Test-Path -LiteralPath (Join-Path $archiveRoot $folderName)) {
            $folderName = "${baseName}_$n"
            $n++
        }

        $targetEntry = Join-Path $archiveRoot $folderName
        New-Item -ItemType Directory -Path $targetEntry -Force | Out-Null
        Copy-Item -LiteralPath $destSlot.FullName -Destination $targetEntry -Recurse -Force
        [void]$archivedDigests.Add($destDigest)
        Write-Output "Archived overwritten $($meta.Kind) ($($meta.Mission)) -> archive\$folderName"
    }
    return
}

# Mode -eq 'readme'
function Build-SaveSection([string]$baseDir, [string]$runnerLabel, [string]$prefix, [string]$subHeading) {
    $sRoot = Join-Path $baseDir $saveRel
    $aRoot = Join-Path $baseDir 'archive'

    $rows = @()
    if (Test-Path -LiteralPath $sRoot) {
        foreach ($dir in (Get-ChildItem -LiteralPath $sRoot -Directory)) {
            $m = Read-SaveMeta $dir
            if ($m) { $rows += $m }
        }
        $rows = @($rows | Sort-Object SavedAtRaw -Descending)
    }

    $archivedRows = @()
    if (Test-Path -LiteralPath $aRoot) {
        foreach ($entry in (Get-ChildItem -LiteralPath $aRoot -Directory)) {
            $slotDir = Get-ChildItem -LiteralPath $entry.FullName -Directory | Select-Object -First 1
            if (-not $slotDir) { continue }
            $m = Read-SaveMeta $slotDir
            if ($m) {
                $archivedRows += [PSCustomObject]@{
                    Kind       = $m.Kind
                    Mission    = $m.Mission
                    Slot       = $m.Slot
                    Version    = $m.Version
                    SavedAt    = $m.SavedAt
                    SavedAtRaw = $m.SavedAtRaw
                    SizeKB     = $m.SizeKB
                    Folder     = $entry.Name
                }
            }
        }
        $archivedRows = @($archivedRows | Sort-Object SavedAtRaw -Descending)
    }

    $activeManual  = @($rows | Where-Object { $_.Kind -like 'Slot *' }).Count
    $autosaveCount = @($rows | Where-Object { $_.Kind -eq 'Autosave' }).Count
    $archivedCount = $archivedRows.Count
    $totalManual   = $activeManual + $archivedCount

    $out = @()
    if ($archivedCount -gt 0) {
        $out += "Total: **$totalManual manual saves** ($activeManual active + $archivedCount archived) + **$autosaveCount autosave**."
    } else {
        $out += "Total: **$activeManual manual saves** + **$autosaveCount autosave**."
    }
    $out += ''
    $out += "$subHeading Active Slots (``${prefix}saves/``)"
    $out += ''
    $out += '| Slot | Mission / Label | Container | Rev | Saved At | Size |'
    $out += '|---|---|---|---|---|---|'
    foreach ($r in $rows) {
        $out += "| **$($r.Kind)** | **$($r.Mission)** | ``$($r.Slot)`` | ``$($r.Version)`` | $($r.SavedAt) | $($r.SizeKB) |"
    }

    $restoreBase = if ($runnerLabel -eq 'Darner') { '%LOCALAPPDATA%\darner' } elseif ($runnerLabel -eq 'Tequila') { '%LOCALAPPDATA%\larp' } else { $runnerLabel }
    if ($archivedCount -gt 0) {
        $out += ''
        $out += "$subHeading Archived Saves (``${prefix}archive/``)"
        $out += ''
        $out += '| Original Slot | Mission / Label | Container | Rev | Saved At | Size | Folder |'
        $out += '|---|---|---|---|---|---|---|'
        foreach ($a in $archivedRows) {
            $out += "| **$($a.Kind)** | **$($a.Mission)** | ``$($a.Slot)`` | ``$($a.Version)`` | $($a.SavedAt) | $($a.SizeKB) | ``${prefix}archive/$($a.Folder)`` |"
        }
        $out += ''
        $out += "> To restore an archived save, copy the ``SARC...`` folder inside ``${prefix}archive/<folder>/`` into ``$restoreBase\data\7952987A\saves\0009000000000001\00000000-0000-0000-0000-00007952987a\`` (replacing that slot's folder)."
    }

    $out += ''
    $out += "> Keep both ``${prefix}saves/`` and ``${prefix}storage/`` together when restoring into ``$restoreBase\data\7952987A\``."
    return $out
}

$tequilaSub = Join-Path $DestDir 'tequila'
$hasTequila = ($Label -eq 'Larp') -and (Test-Path -LiteralPath (Join-Path $tequilaSub $saveRel))
$darnerSub = Join-Path $DestDir 'darner'
$hasDarner = ($Label -eq 'Larp') -and (Test-Path -LiteralPath (Join-Path $darnerSub $saveRel))
$vodkaSub = Join-Path $DestDir 'vodka'
$hasVodka = ($Label -eq 'Larp') -and (Test-Path -LiteralPath (Join-Path $vodkaSub $saveRel))
$p1Sub = Join-Path $DestDir 'playthrough-1'
$hasP1 = ($Label -eq 'Larp') -and (Test-Path -LiteralPath (Join-Path $p1Sub $saveRel))

$md = @()
$md += '# GTA 6 Save Backups (`7952987A`)'
$md += ''
$md += "Last updated: $(Get-Date -Format 'yyyy-MM-dd HH:mm') (auto-generated from save headers; folder names kept intact for Xbox/LarpCity/VODKA/Darner/Tequila compatibility)."

if ($hasTequila -or $hasDarner -or $hasVodka -or $hasP1) {
    if ($hasVodka) {
        $md += ''
        $md += '## VODKA — Playthrough 2 (`vodka/`)'
        $md += ''
        $md += 'Also mirrored in [`vodka/README.md`](vodka/README.md).'
        $md += ''
        $md += Build-SaveSection -baseDir $vodkaSub -runnerLabel 'Vodka' -prefix 'vodka/' -subHeading '###'
    }
    if ($hasP1) {
        $md += ''
        $md += '## Playthrough 1 Archive Snapshot (`playthrough-1/`)'
        $md += ''
        $md += 'Frozen complete backup of Playthrough 1 (including `SARC0015 v3139` autosave and all 15 manual slots, also tagged `playthrough-1`).'
        $md += ''
        $md += Build-SaveSection -baseDir $p1Sub -runnerLabel 'Vodka' -prefix 'playthrough-1/' -subHeading '###'
    }
    if ($hasTequila) {
        $md += ''
        $md += '## Tequila (`tequila/`)'
        $md += ''
        $md += 'Also mirrored in [`tequila/README.md`](tequila/README.md).'
        $md += ''
        $md += Build-SaveSection -baseDir $tequilaSub -runnerLabel 'Tequila' -prefix 'tequila/' -subHeading '###'
    }
    if ($hasDarner) {
        $md += ''
        $md += '## Darner (`darner/`)'
        $md += ''
        $md += 'Also mirrored in [`darner/README.md`](darner/README.md).'
        $md += ''
        $md += Build-SaveSection -baseDir $darnerSub -runnerLabel 'Darner' -prefix 'darner/' -subHeading '###'
    }
    $md += ''
    $md += '## LarpCity (`saves/`)'
    $md += ''
    $md += Build-SaveSection -baseDir $DestDir -runnerLabel $Label -prefix '' -subHeading '###'
} else {
    $md += ''
    $md += Build-SaveSection -baseDir $DestDir -runnerLabel $Label -prefix '' -subHeading '##'
}

Set-Content -Path (Join-Path $DestDir 'README.md') -Value ($md -join "`n") -Encoding UTF8
