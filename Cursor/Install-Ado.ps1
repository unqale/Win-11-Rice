$ErrorActionPreference = "Stop"
$source = Split-Path -Parent $MyInvocation.MyCommand.Path
$target = Join-Path $env:WINDIR "Cursors\Ado"
New-Item -ItemType Directory -Force -Path $target | Out-Null

Get-ChildItem -LiteralPath $source -Filter "*.ani" -File | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination $target -Force
}

$map = [ordered]@{
    "AppStarting" = "Ado (2).ani"
    "Arrow"       = "$env:WINDIR\Cursors\aero_arrow.cur"
    "Crosshair"   = "Ado (3).ani"
    "Hand"        = "Link.ani"
    "Help"        = "Ado (1).ani"
    "IBeam"       = "Ado (4).ani"
    "No"          = "Ado (6).ani"
    "NWPen"       = "Ado (5).ani"
    "SizeAll"     = "Ado (10).ani"
    "SizeNESW"    = "Diagonal2.ani"
    "SizeNS"      = "Ado (7).ani"
    "SizeNWSE"    = "Ado (9).ani"
    "SizeWE"      = "Ado (8).ani"
    "UpArrow"     = "Ado (11).ani"
    "Wait"        = "Busy.ani"
}
$cursorKey = "HKCU:\Control Panel\Cursors"
foreach ($entry in $map.GetEnumerator()) {
    Set-ItemProperty -Path $cursorKey -Name $entry.Key -Value $(if ([System.IO.Path]::IsPathRooted($entry.Value)) { $entry.Value } else { Join-Path $target $entry.Value })
}
$scheme = ($map.Values | ForEach-Object { if ([System.IO.Path]::IsPathRooted($_)) { $_ } else { Join-Path $target $_ } }) -join ","
New-Item -Path "HKCU:\Control Panel\Cursors\Schemes" -Force | Out-Null
Set-ItemProperty -Path "HKCU:\Control Panel\Cursors\Schemes" -Name "Ado" -Value $scheme
Set-ItemProperty -Path $cursorKey -Name "Scheme Source" -Value 2
rundll32.exe user32.dll,UpdatePerUserSystemParameters
Write-Host "Ado cursor scheme installed. Open Mouse Properties > Pointers and select Ado if needed."
