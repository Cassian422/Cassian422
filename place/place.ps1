# The pixel wall. Runs in GitHub Actions (see .github/workflows/pixel.yml) and on a PC to redraw.
#   place.ps1                         redraw the wall
#   place.ps1 -Do issues              place the pixels asked for in the open "pixel" issues
#   place.ps1 -Do remove -Who name    remove every pixel of one person
#   place.ps1 -Do reset               empty the wall
param(
    [ValidateSet('draw', 'issues', 'remove', 'reset')][string]$Do = 'draw',
    [string]$Who = '',
    [string]$TestFile = ''   # JSON list of issues: nothing is pushed or closed
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$csv = Join-Path $PSScriptRoot 'pixels.csv'
$utf8 = New-Object Text.UTF8Encoding $false
$columns = 40; $rows = 16; $waitSeconds = 60
$colors = [ordered]@{
    White = 'white'; Gray = 'gray'; Red = 'tomato'; Orange = 'orange'; Yellow = 'gold'; Green = 'limegreen'
    Teal = 'teal'; Sky = 'deepskyblue'; Blue = 'royalblue'; Purple = 'mediumorchid'; Pink = 'hotpink'; Brown = 'saddlebrown'; Eraser = ''
}

function Get-Now { [DateTime]::UtcNow.ToString('yyyy-MM-ddTHH:mm:ssZ', [Globalization.CultureInfo]::InvariantCulture) }
function Get-Age([string]$at) {
    ([DateTimeOffset]::UtcNow - [DateTimeOffset]::Parse($at, [Globalization.CultureInfo]::InvariantCulture)).TotalSeconds
}

$wall = [ordered]@{}
if (Test-Path $csv) {
    foreach ($line in [IO.File]::ReadAllLines($csv) | Select-Object -Skip 1) {
        if (-not $line) { continue }
        $x, $y, $color, $by, $at = $line -split ','
        $wall["$x,$y"] = @{ x = [int]$x; y = [int]$y; color = $color; by = $by; at = $at }
    }
}

# Only values from the lists above get through: nothing typed by a visitor is ever run or written
function Add-Pixel($issue) {
    $by = [string]$issue.author.login
    if ($by -notmatch '^[A-Za-z0-9-]{1,39}$') { return 'This account cannot place pixels.' }
    $body = [string]$issue.body
    $c = [regex]::Match($body, '### Column\s+(\d{1,2})\s'); $r = [regex]::Match($body, '### Row\s+([A-P])\s')
    $k = [regex]::Match($body, '### Color\s+\S*?\s?(' + ($colors.Keys -join '|') + ')\s*$')
    if (-not ($c.Success -and $r.Success -and $k.Success)) { return 'I could not read this one. Please use the form, without changing its text.' }
    $x = [int]$c.Groups[1].Value; $y = [int][char]$r.Groups[1].Value - 64; $color = $k.Groups[1].Value
    if ($x -lt 1 -or $x -gt $columns) { return 'This column does not exist.' }
    if ($by -ne $env:GITHUB_REPOSITORY_OWNER) {
        foreach ($p in $wall.Values) {
            if ($p.by -eq $by -and (Get-Age $p.at) -lt $waitSeconds) { return "One pixel per minute, please try again in a moment." }
        }
    }
    $key = "$x,$y"
    if ($wall.Contains($key)) { $wall.Remove($key) }
    $wall[$key] = @{ x = $x; y = $y; color = $color; by = $by; at = Get-Now }
    if ($color -eq 'Eraser') { return "Erased $($r.Groups[1].Value)$x." }
    "Your $($color.ToLower()) pixel is on the wall at $($r.Groups[1].Value)$x."
}

$replies = @()
if ($Do -eq 'issues') {
    if ($TestFile) { $json = [IO.File]::ReadAllText($TestFile) }
    else {
        $json = (gh issue list --label pixel --state open --limit 200 --json 'number,author,body') -join "`n"
        if ($LASTEXITCODE -ne 0) { throw 'Could not list the issues' }
    }
    $list = $json | ConvertFrom-Json
    foreach ($issue in @($list) | Sort-Object { [int]$_.number }) {
        if (-not $issue) { continue }
        $replies += , @([int]$issue.number, (Add-Pixel $issue))
    }
}
if ($Do -eq 'reset') { $wall.Clear() }
if ($Do -eq 'remove') {
    if (-not $Who) { throw 'Give the name of the account in Who' }
    foreach ($key in @($wall.Keys)) { if ($wall[$key].by -eq $Who) { $wall.Remove($key) } }
}

$text = "x,y,color,by,at`n"
foreach ($p in $wall.Values) { $text += "$($p.x),$($p.y),$($p.color),$($p.by),$($p.at)`n" }
[IO.File]::WriteAllText($csv, $text, $utf8)

# ---------------------------------------------------------------- drawing
$left = 28; $top = 26; $size = 20
$w = $columns * $size; $h = $rows * $size
$grid = ''
for ($i = 0; $i -le $columns; $i++) { $grid += "M$($left + $i * $size) ${top}v$h" }
for ($i = 0; $i -le $rows; $i++) { $grid += "M$left $($top + $i * $size)h$w" }
$labels = ''
for ($i = 1; $i -le $columns; $i++) { $labels += "<text x=`"$($left + ($i - 0.5) * $size)`" y=`"18`">$i</text>" }
for ($i = 1; $i -le $rows; $i++) { $labels += "<text x=`"15`" y=`"$($top + $i * $size - 6)`">$([char](64 + $i))</text>" }
$paths = ''
foreach ($name in $colors.Keys) {
    if ($name -eq 'Eraser') { continue }
    $d = ''
    foreach ($p in $wall.Values) { if ($p.color -eq $name) { $d += "M$($left + ($p.x - 1) * $size) $($top + ($p.y - 1) * $size)h${size}v${size}h-${size}z" } }
    if ($d) { $paths += "`n<path fill=`"$($colors[$name])`" d=`"$d`"/>" }
}
$last = $wall.Values | Where-Object { $_.color -ne 'Eraser' } | Select-Object -Last 1
if ($last) { $paths += "`n<rect class=`"last`" x=`"$($left + ($last.x - 1) * $size + 1)`" y=`"$($top + ($last.y - 1) * $size + 1)`" width=`"18`" height=`"18`"/>" }
$height = $top + $h + 12
$svg = @"
<svg xmlns="http://www.w3.org/2000/svg" width="840" height="$height" viewBox="0 0 840 $height" role="img" aria-label="Pixel wall">
<style>
text{font:10px 'Segoe UI',system-ui,-apple-system,Helvetica,Arial,sans-serif;fill:#8c8c8c;text-anchor:middle}
path{shape-rendering:crispEdges}
.last{fill:none;stroke:#121212;stroke-width:2;animation:last 1s step-end infinite}
@keyframes last{0%{stroke:#121212}50%{stroke:white}}
@media (prefers-reduced-motion:reduce){*{animation:none!important}}
</style>
<rect x=".5" y=".5" width="839" height="$($height - 1)" rx="4" fill="#121212" stroke="#333"/>
<path fill="none" stroke="#262626" d="$grid"/>
$labels$paths
</svg>
"@
$svg = $svg.Replace("`r`n", "`n")
$sha = [Security.Cryptography.SHA256]::Create()
$hash = (-join ($sha.ComputeHash($utf8.GetBytes($svg)) | ForEach-Object { $_.ToString('x2') })).Substring(0, 8)
$assets = Join-Path $root 'assets'
Get-ChildItem $assets -Filter 'wall.*.svg' | Remove-Item
[IO.File]::WriteAllText((Join-Path $assets "wall.$hash.svg"), $svg, $utf8)
$readme = Join-Path $root 'README.md'
[IO.File]::WriteAllText($readme, ([IO.File]::ReadAllText($readme) -replace 'assets/wall\.\w+\.svg', "assets/wall.$hash.svg"), $utf8)

if ($TestFile) { $replies | ForEach-Object { "#$($_[0]) $($_[1])" }; return }
if (-not $env:GITHUB_ACTIONS) { return }

# ---------------------------------------------------------------- publish, then answer
Set-Location $root
git config user.name 'github-actions[bot]'
git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
git add -A place assets README.md
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
    git commit -q -m 'Update the pixel wall'
    $pushed = $false
    foreach ($try in 1..4) {
        git push -q
        if ($LASTEXITCODE -eq 0) { $pushed = $true; break }
        git pull -q --rebase
        if ($LASTEXITCODE -ne 0) { throw 'The wall changed at the same time somewhere else' }
    }
    if (-not $pushed) { throw 'Could not push the wall' }
}
foreach ($reply in $replies) {
    gh issue close $reply[0] --comment $reply[1]
}
exit 0
