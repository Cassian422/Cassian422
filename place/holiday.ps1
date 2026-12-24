# Which holiday is it? Loaded by place.ps1 and build.ps1. The dates are in docs/party/calendar.json.
function Get-Easter([int]$y) {
    $f = { param($a, $b) [int][math]::Floor($a / $b) }
    $a = $y % 19; $b = & $f $y 100; $c = $y % 100; $d = & $f $b 4; $e = $b % 4
    $g = & $f ($b - (& $f ($b + 8) 25) + 1) 3
    $h = (19 * $a + $b - $d - $g + 15) % 30
    $l = (32 + 2 * $e + 2 * (& $f $c 4) - $h - $c % 4) % 7
    $m = & $f ($a + 11 * $h + 22 * $l) 451
    $n = $h + $l - 7 * $m + 114
    New-Object DateTime $y, (& $f $n 31), ($n % 31 + 1)
}

# Midnight in Belgium, not in the data center
function Get-Today {
    $zone = foreach ($id in 'Europe/Brussels', 'Romance Standard Time') { try { [TimeZoneInfo]::FindSystemTimeZoneById($id); break } catch { } }
    [TimeZoneInfo]::ConvertTimeFromUtc([DateTime]::UtcNow, $zone).Date
}

function Get-Holiday([DateTime]$day = (Get-Today)) {
    $calendar = [IO.File]::ReadAllText((Join-Path (Split-Path $PSScriptRoot) 'docs/party/calendar.json')) | ConvertFrom-Json
    $now = $day.ToString('MM-dd', [Globalization.CultureInfo]::InvariantCulture)
    foreach ($h in $calendar) {
        if ($h.easter) {
            $away = ($day.Date - (Get-Easter $day.Year)).Days
            if ($away -ge $h.easter[0] -and $away -le $h.easter[1]) { return $h.name }
        }
        elseif ([string]::CompareOrdinal($h.from, $h.to) -le 0) {
            if ([string]::CompareOrdinal($now, $h.from) -ge 0 -and [string]::CompareOrdinal($now, $h.to) -le 0) { return $h.name }
        }
        elseif ([string]::CompareOrdinal($now, $h.from) -ge 0 -or [string]::CompareOrdinal($now, $h.to) -le 0) { return $h.name }
    }
    ''
}

# Put the banner of the day in the README
function Set-Banner([string]$text, [string]$holiday = (Get-Holiday)) {
    $base = if ($holiday) { "banner-$holiday" } else { 'banner' }
    $file = Get-ChildItem (Join-Path (Split-Path $PSScriptRoot) 'assets') -Filter "$base.*.svg" | Select-Object -First 1
    if (-not $file) { return $text }
    $text -replace 'assets/banner[\w-]*\.\w+\.svg', "assets/$($file.Name)"
}
