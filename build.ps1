# Generates the SVG files of the profile README: .\build.ps1
$ErrorActionPreference = 'Stop'
$out = Join-Path $PSScriptRoot 'assets'
New-Item -ItemType Directory -Force $out | Out-Null

$bg = '#121212'
$off = '#3d3d3d'
$ink = '#f2f2f2'
$trio = 'gold', 'deepskyblue', 'tomato'
$sans = "'Segoe UI',system-ui,-apple-system,Helvetica,Arial,sans-serif"

function Format-Pct([double]$v) { [math]::Round($v, 3).ToString([Globalization.CultureInfo]::InvariantCulture) }

# Pixel rows -> one SVG path
function Get-PixelPath($rows, [double]$x, [double]$y, [double]$cell) {
    $d = ''
    for ($r = 0; $r -lt $rows.Count; $r++) {
        foreach ($m in [regex]::Matches($rows[$r], '#+')) {
            $w = $m.Length * $cell
            $d += "M$($x + $m.Index * $cell) $($y + $r * $cell)h${w}v${cell}h-${w}z"
        }
    }
    $d
}

function Save-Svg($name, $w, $h, $label, $css, $body) {
    $svg = @"
<svg xmlns="http://www.w3.org/2000/svg" width="$w" height="$h" viewBox="0 0 $w $h" role="img" aria-label="$label">
<style>
$css
@media (prefers-reduced-motion:reduce){*{animation:none!important}}
</style>
$body
</svg>
"@
    [IO.File]::WriteAllText((Join-Path $out $name), $svg.Replace("`r`n", "`n"), (New-Object Text.UTF8Encoding $false))
}

# ---------------------------------------------------------------- banner
$font = @{
    'C' = '#####', '#....', '#....', '#....', '#....', '#....', '#####'
    'A' = '#####', '#...#', '#...#', '#####', '#...#', '#...#', '#...#'
    'S' = '#####', '#....', '#....', '#####', '....#', '....#', '#####'
    'I' = '#####', '..#..', '..#..', '..#..', '..#..', '..#..', '#####'
    'N' = '#...#', '#...#', '##..#', '#.#.#', '#..##', '#...#', '#...#'
    '4' = '...#.', '..##.', '.#.#.', '#..#.', '#####', '...#.', '...#.'
    '2' = '#####', '....#', '....#', '#####', '#....', '#....', '#####'
}
$word = 'CASSIAN42'
$cell = 14; $left = 49; $top = 92
$loop = 7.5; $hop = 0.4 / $loop * 100

# Pixel column of each landing (twice on the N) and the letter it hits
$cols = 2, 8, 14, 20, 26, 32, 36, 40, 45, 50
$hits = 0, 1, 2, 3, 4, 5, 6, 6, 7, 8

$xs = @(-30)
foreach ($c in $cols) { $xs += $left + ($c + 0.5) * $cell }
$xs += 870

$kx = ''; $ky = ''; $kr = ''
for ($i = 0; $i -lt $xs.Count; $i++) {
    $p = Format-Pct ($i * $hop)
    $kx += "$p%{transform:translateX($($xs[$i])px)}"
    $kr += "$p%{transform:rotate($(90 * $i)deg)}"
    $ky += "$p%{transform:translateY(0);animation-timing-function:cubic-bezier(.33,.67,.67,1)}"
    if ($i -lt $xs.Count - 1) {
        $ky += "$(Format-Pct (($i + 0.5) * $hop))%{transform:translateY(-46px);animation-timing-function:cubic-bezier(.33,0,.67,.33)}"
    }
}
$kx += '100%{transform:translateX(870px)}'
$ky += '100%{transform:translateY(0)}'
$kr += "100%{transform:rotate($(90 * ($xs.Count - 1))deg)}"

$css = @"
.x{animation:bx ${loop}s linear infinite}
.y{animation:by ${loop}s linear infinite}
.r{animation:br ${loop}s linear infinite}
.x{transform:translateX(-30px)}
@keyframes bx{$kx}
@keyframes by{$ky}
@keyframes br{$kr}
"@
$body = "<rect x=`".5`" y=`".5`" width=`"839`" height=`"229`" rx=`"4`" fill=`"$bg`" stroke=`"#333`"/>`n"
for ($l = 0; $l -lt $word.Length; $l++) {
    $color = $trio[$l % 3]
    $lands = @(); for ($i = 0; $i -lt $hits.Count; $i++) { if ($hits[$i] -eq $l) { $lands += ($i + 1) * $hop } }
    $on = $lands[0]
    $css += "`n.l$l{fill:$color;animation:c$l ${loop}s linear infinite,d$l ${loop}s linear infinite}"
    $css += "`n@keyframes c$l{0%,$(Format-Pct $on)%{fill:$off}$(Format-Pct ($on + 0.2))%,93%{fill:$color}97%,100%{fill:$off}}"
    $dip = '0%{transform:translateY(0)}'
    foreach ($p in $lands) {
        $dip += "$(Format-Pct $p)%{transform:translateY(0)}$(Format-Pct ($p + 0.9))%{transform:translateY(6px)}$(Format-Pct ($p + 3))%{transform:translateY(0)}"
    }
    $css += "`n@keyframes d$l{${dip}100%{transform:translateY(0)}}"
    $body += "<path class=`"l$l`" d=`"$(Get-PixelPath $font[[string]$word[$l]] ($left + $l * 6 * $cell) $top $cell)`"/>`n"
}
$cy = $top - 11
$body += "<g transform=`"translate(0 $cy)`"><g class=`"x`"><g class=`"y`"><g class=`"r`"><path fill=`"$ink`" d=`"M-11-11h22v22h-22z`"/><path fill=`"$bg`" d=`"M-6-5h4v5h-4zM3-5h4v5h-4z`"/></g></g></g></g>"
Save-Svg 'banner.svg' 840 230 'Cassian42' $css $body

# ---------------------------------------------------------------- cards
function Get-CardBody($title, $line1, $line2) {
    @"
<rect x=".5" y=".5" width="399" height="119" rx="4" fill="$bg" stroke="#333"/>
<text x="112" y="46" fill="$ink" font-family="$sans" font-size="18" font-weight="600">$title</text>
<text fill="#a8a8a8" font-family="$sans" font-size="14"><tspan x="112" y="72">$line1</tspan><tspan x="112" y="92">$line2</tspan></text>
"@
}

$crisp = 'path{shape-rendering:crispEdges}'

# Ring on a 13x13 grid, filled clockwise in 24 steps: green / orange from 50 % / red from 80 % like the tray icon
$steps = @{}
foreach ($y in 0..12) { foreach ($x in 0..12) {
    $dist = [math]::Sqrt(($x - 6) * ($x - 6) + ($y - 6) * ($y - 6))
    if ($dist -lt 4.4 -or $dist -gt 6.5) { continue }
    $turn = [math]::Atan2($x - 6, 6 - $y) / (2 * [math]::PI)
    if ($turn -lt 0) { $turn += 1 }
    $steps[[int][math]::Floor($turn * 24 + 0.001)] += "M$(23 + $x * 5) $(27 + $y * 5)h5v5h-5z"
} }
$css = "$crisp`n.p{transform-origin:55.5px 59.5px;animation:w 1.2s steps(4) infinite}@keyframes w{to{transform:rotate(360deg)}}"
$body = Get-CardBody 'cool-token-usage-ring' 'Your Claude Code limits as a ring' 'in the Windows 11 taskbar'
$colors = @(@(0, 'mediumseagreen'), @(12, 'orange'), @(19, 'tomato'))
for ($i = 0; $i -lt 24; $i++) {
    if (-not $steps[$i]) { continue }
    $now = ($colors | Where-Object { $_[0] -le $i } | Select-Object -Last 1)[1]
    $k = "0%{fill:$off}$(4 + $i * 3.5)%{fill:$now}"
    foreach ($c in $colors) { if ($c[0] -gt $i) { $k += "$(4 + $c[0] * 3.5)%{fill:$($c[1])}" } }
    $rest = if ($i -lt 11) { 'mediumseagreen' } else { $off }
    $css += "`n.q$i{fill:$rest;animation:r$i 8s step-end infinite}@keyframes r$i{${k}96%{fill:$off}}"
    $body += "`n<path class=`"q$i`" d=`"$($steps[$i])`"/>"
}
$body += "`n<path class=`"p`" fill=`"orange`" d=`"M48 52h15v10h-5v-5h-5v5h-5z`"/>"
Save-Svg 'ring.svg' 400 120 'cool-token-usage-ring: your Claude Code limits as a ring in the Windows 11 taskbar' $css $body

# Counter: four 5x7 digits that roll up to 2222
$digits = @(
    @('.###.', '#...#', '#..##', '#.#.#', '##..#', '#...#', '.###.'), @('..#..', '.##..', '..#..', '..#..', '..#..', '..#..', '.###.'),
    @('.###.', '#...#', '....#', '...#.', '..#..', '.#...', '#####'), @('.###.', '#...#', '....#', '..##.', '....#', '#...#', '.###.'),
    @('...#.', '..##.', '.#.#.', '#..#.', '#####', '...#.', '...#.'), @('#####', '#....', '####.', '....#', '....#', '#...#', '.###.'),
    @('..##.', '.#...', '#....', '####.', '#...#', '#...#', '.###.'), @('#####', '....#', '...#.', '..#..', '.#...', '.#...', '.#...'),
    @('.###.', '#...#', '#...#', '.###.', '#...#', '#...#', '.###.'), @('.###.', '#...#', '#...#', '.####', '....#', '...#.', '.##..'))
$values = '0000', '0013', '0096', '0184', '0277', '0391', '0508', '0640', '0765', '0902', '1037', '1175', '1290', '1388', '1504', '1609', '1741', '1874', '1966', '2051', '2138', '2222'
$css = "$crisp`n.n{fill:deepskyblue}`n.a{animation:a .8s step-end infinite}@keyframes a{0%{transform:translateY(0)}50%{transform:translateY(3px)}}"
$body = Get-CardBody 'reply-token-count' 'How many tokens Claude wrote,' 'on the line that closes each reply'
$strip = ''
for ($n = 0; $n -lt 10; $n++) { $strip += Get-PixelPath $digits[$n] 0 ($n * 30) 3 }
$body += "`n<defs><clipPath id=`"k`"><path d=`"M22 66h69v21h-69z`"/></clipPath><path id=`"s`" d=`"$strip`"/></defs>"
$body += "`n<g class=`"a`"><path fill=`"deepskyblue`" d=`"$(Get-PixelPath @('...##', '...##', '...##', '...##', '#######', '.#####', '..###', '...#') 43 30 3)`"/>"
$body += "<path fill=`"steelblue`" d=`"$(Get-PixelPath @('.....#', '.....#', '.....#', '.....#', '.......##', '......##', '.....##', '....##', '....#') 43 30 3)`"/></g>"
$body += "`n<g clip-path=`"url(#k)`">"
for ($c = 0; $c -lt 4; $c++) {
    $k = ''
    for ($v = 0; $v -lt $values.Count; $v++) { $k += "$(Format-Pct ($v * 2.6))%{transform:translateY(-$(30 * [int][string]$values[$v][$c])px)}" }
    $css += "`n.o$c{transform:translateY(-60px);animation:o$c 6s step-end infinite}@keyframes o$c{$k}"
    $body += "<g transform=`"translate($(22 + $c * 18) 66)`"><use class=`"n o$c`" href=`"#s`"/></g>"
}
$body += '</g>'
Save-Svg 'count.svg' 400 120 'reply-token-count: how many tokens Claude wrote, on the line that closes each reply' $css $body

. (Join-Path $PSScriptRoot 'cards.ps1')
. (Join-Path $PSScriptRoot 'links.ps1')

Get-ChildItem $out | Select-Object Name, Length
