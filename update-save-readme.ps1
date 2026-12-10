$ErrorActionPreference = 'SilentlyContinue'
$dataDir = $PSScriptRoot
$saveRoot = "$dataDir\saves\0009000000000001\00000000-0000-0000-0000-00007952987a"

$rows = @()
Get-ChildItem $saveRoot -Directory | Sort-Object LastWriteTime -Descending | ForEach-Object {
    $dir = $_
    $slotId = ($dir.Name -split '~')[0]
    $ver = Get-ChildItem $dir.FullName -Directory | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if (-not $ver) { return }
    $files = Get-ChildItem $ver.FullName -File
    $sizeKB = [math]::Round(($files | Measure-Object Length -Sum).Sum / 1KB, 1)

    $label = $slotId
    $hdr = Join-Path $ver.FullName "0"
    if (Test-Path $hdr) {
        $bytes = [System.IO.File]::ReadAllBytes($hdr)
        $len = [Math]::Min($bytes.Length, 4096)
        $u16 = [System.Text.Encoding]::Unicode.GetString($bytes[0..($len - 1)])
        $m = [regex]::Match($u16, '(?:\(Autosave\)|Autosave\)|[A-Za-z])[A-Za-z0-9 :\-\''\(\),\.%]{3,60}')
        if ($m.Success) {
            $label = $m.Value.Trim() -replace '^Autosave\)', '(Autosave)'
        }
    }

    $kind = if ($slotId -eq 'SARC0015') { 'Autosave' }
            elseif ($slotId -match '^SARC(\d+)$') { "Slot $([int]$matches[1] + 1)" }
            else { 'Profile' }

    $rows += [PSCustomObject]@{
        Kind    = $kind
        Mission = $label
        Slot    = $slotId
        Version = $ver.Name
        SavedAt = $dir.LastWriteTime.ToString('yyyy-MM-dd HH:mm')
        SizeKB  = "$sizeKB KB"
        Folder  = $dir.Name
    }
}

$md = @()
$md += "# GTA 6 Save Backups (`7952987A`)"
$md += ""
$md += "Last updated: $(Get-Date -Format 'yyyy-MM-dd HH:mm') (auto-generated from save headers; folder names kept intact for Xbox/LarpCity compatibility)."
$md += ""
$md += "| Slot | Mission / Label | Container | Rev | Saved At | Size |"
$md += "|---|---|---|---|---|---|"
foreach ($r in $rows) {
    $md += "| **$($r.Kind)** | **$($r.Mission)** | ``$($r.Slot)`` | ``$($r.Version)`` | $($r.SavedAt) | $($r.SizeKB) |"
}
$md += ""
$md += "> Keep both ``saves/`` and ``storage/`` together when restoring into ``Larp\data\7952987A\``."

Set-Content -Path "$dataDir\README.md" -Value ($md -join "`n") -Encoding UTF8
