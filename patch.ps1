param([switch]$Restore)
$ErrorActionPreference = "Stop"
$exe = Join-Path $PSScriptRoot "Stack.exe"
$bak = "$exe.bak"

# Supported Stack.exe builds, identified by SHA-256
$builds = @{
    "C1153D02ED8C03020EC978E38D268F2466A30972EBCA8FB788D844556ABFBBD8" = @{
        Name = "GOG";   Tick = 0x598B28; Rate = 0x543AA0; RateAddr = 0x009452A0; Loads = @(0x220CB8, 0x2223E1) }
    "FE6ECD41EFDA4A96DE618F5B2B23C6BBD7009FFADC1A97DE2122EE2FB1420F35" = @{
        Name = "Steam"; Tick = 0x59AF88; Rate = 0x544210; RateAddr = 0x00945610; Loads = @(0x221978, 0x2230A1) }
}

if (!(Test-Path $exe)) { Write-Host "Put these files in the Stacking folder, next to Stack.exe."; return }
if ($Restore) {
    if (!(Test-Path $bak)) { Write-Host "No backup found."; return }
    Copy-Item $bak $exe -Force; Write-Host "Original Stack.exe restored."; return
}

# An unmodified supported exe gets a fresh backup
if ($builds.ContainsKey((Get-FileHash $exe -Algorithm SHA256).Hash)) { Copy-Item $exe $bak -Force }
$build = $null
if (Test-Path $bak) { $build = $builds[(Get-FileHash $bak -Algorithm SHA256).Hash] }
if (!$build) { Write-Host "Unsupported Stack.exe version. Nothing changed."; return }

$in = Read-Host "Target FPS (30-240, Enter for 60)"
if (!$in) { $in = "60" }
if ($in -notmatch "^\d{2,3}$" -or [int]$in -lt 30 -or [int]$in -gt 240) { Write-Host "Invalid number."; return }
$fps = [single]$in

$d = [IO.File]::ReadAllBytes($bak)
function Put($offset, [byte[]]$bytes) { [Array]::Copy($bytes, 0, $d, $offset, $bytes.Length) }
Put $build.Tick ([BitConverter]::GetBytes([single](1 / $fps)))
Put $build.Rate ([BitConverter]::GetBytes($fps))
foreach ($o in $build.Loads) { Put $o ([BitConverter]::GetBytes([uint32]$build.RateAddr)) }
[IO.File]::WriteAllBytes($exe, $d)
Write-Host "Patched the $($build.Name) version for $in FPS."
