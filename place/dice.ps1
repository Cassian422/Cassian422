# Rolls the dice of the banner: when does the saucer show, when does the black hole?
# An image in a README cannot draw at random, so the robot draws a new half hour of luck every 30 minutes.
#   dice.ps1 -Out folder     writes banner.svg (the one of the day) and one preview per holiday
param([Parameter(Mandatory)][string]$Out, [int]$Seed = -1)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'holiday.ps1')
$assets = Join-Path (Split-Path $PSScriptRoot) 'assets'
$pass = 7.5; $passes = 240          # one crossing of the cube, half an hour
$ufoChance = 1 / 6                  # 3 draws a minute: once every 2 minutes on average
$rareChance = 0.15                  # 4 draws every 3 minutes: once every 5 minutes on average

function Get-Percent([double]$n) { [math]::Round($n / $passes * 100, 6).ToString([Globalization.CultureInfo]::InvariantCulture) + '%' }

# What each crossing shows. The sleigh, the witch and so on use the first 2 crossings of every 8: nothing else starts there
function Get-Luck([Random]$random, [string]$force = '') {
    $show = @('main') * $passes
    for ($i = 0; $i -lt $passes; $i++) {
        if ($show[$i] -ne 'main') { continue }
        $rare = ($i % 3 -eq 0 -and $i % 8 -in 2, 3, 4, 5 -and $random.NextDouble() -lt $rareChance) -or ($force -eq 'rare' -and $i -eq 0)
        $ufo = ($i % 8 -in 2, 4, 6 -and $random.NextDouble() -lt $ufoChance) -or ($force -eq 'ufo' -and $i -eq 0)
        if ($rare) { foreach ($k in 0..2) { $show[$i + $k] = 'rare' } }
        elseif ($ufo) { foreach ($k in 0..1) { $show[$i + $k] = 'secret' } }
    }
    $show
}
function Get-Gates($show) {
    foreach ($name in 'main', 'secret', 'rare') {
        $frames = ''; $before = $null
        for ($i = 0; $i -lt $passes; $i++) {
            $now = if ($show[$i] -eq $name) { 'visible' } else { 'hidden' }
            if ($now -ne $before) { $frames += "$(Get-Percent $i){visibility:$now}"; $before = $now }
        }
        ".$name{animation:g$name $($pass * $passes)s step-end infinite}@keyframes g$name{$frames}"
    }
}
function Save-Banner([string]$holiday, [string]$name, $show) {
    $base = if ($holiday) { "banner-$holiday" } else { 'banner' }
    $file = Get-ChildItem $assets -Filter "$base.*.svg" | Select-Object -First 1
    $svg = [IO.File]::ReadAllText($file.FullName)
    if (-not $svg.Contains('/*dice*/')) { throw "No dice in $($file.Name)" }
    [IO.File]::WriteAllText((Join-Path $Out $name), $svg.Replace('/*dice*/', (Get-Gates $show) -join "`n"), (New-Object Text.UTF8Encoding $false))
}

New-Item -ItemType Directory -Force $Out | Out-Null
$Out = (Resolve-Path $Out).Path
$random = if ($Seed -ge 0) { New-Object Random $Seed } else { New-Object Random }
Save-Banner (Get-Holiday) 'banner.svg' (Get-Luck $random)
# Previews: always the same draw, so that these files do not change
Save-Banner '' 'normal.svg' (Get-Luck (New-Object Random 42))
Save-Banner '' 'ufo.svg' (Get-Luck (New-Object Random 42) 'ufo')
Save-Banner '' 'legendary.svg' (Get-Luck (New-Object Random 42) 'rare')
foreach ($h in [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'calendar.json')) | ConvertFrom-Json | ForEach-Object { $_ }) { Save-Banner $h.name "$($h.name).svg" (Get-Luck (New-Object Random 42)) }