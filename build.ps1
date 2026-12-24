# Generates the SVG files of the profile README: .\build.ps1
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'place/holiday.ps1')
$out = Join-Path $PSScriptRoot 'assets'
New-Item -ItemType Directory -Force $out | Out-Null

$bg = '#121212'
$off = '#3d3d3d'
$ink = '#f2f2f2'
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

# One path per color; each letter of the art maps to a color
function Get-Art($rows, $colors, [double]$x = 24, [double]$y = 28, [double]$cell = 9) {
    $r = ''
    foreach ($key in $colors.Keys) {
        $mask = @($rows | ForEach-Object { -join ($_.ToCharArray() | ForEach-Object { if ([string]$_ -ceq $key) { '#' } else { '.' } }) })
        $r += "`n<path fill=`"$($colors[$key])`" d=`"$(Get-PixelPath $mask $x $y $cell)`"/>"
    }
    $r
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
# 14x20 letters: each line is "how many times", then the row
function Expand-Glyph($lines) { foreach ($l in $lines) { $n, $row = $l -split ' '; for ($q = 0; $q -lt [int]$n; $q++) { $row } } }
$round = '1 ..##########..', '1 .############.', '2 ##############'
$foot = '2 ##############', '1 .############.', '1 ..##########..'
$font = @{
    'C' = Expand-Glyph ($round + '2 ####......####', '8 ####..........', '2 ####......####' + $foot)
    'A' = Expand-Glyph ($round + '5 ####......####', '3 ##############', '8 ####......####')
    'S' = Expand-Glyph ($round + '1 ####......####', '3 ####..........', '1 ############..', '1 #############.', '1 .#############', '1 ..############', '3 ..........####', '1 ####......####' + $foot)
    'I' = Expand-Glyph ('4 ##############', '12 .....####.....', '4 ##############')
    'N' = Expand-Glyph ('2 ####......####', '2 #####.....####', '2 ######....####', '2 #######...####', '2 ########..####', '1 ####.####.####', '2 ####..########', '2 ####...#######', '2 ####....######', '2 ####.....#####', '1 ####......####')
    '4' = Expand-Glyph ('1 .......#####..', '1 ......######..', '2 .....#######..', '1 ....########..', '1 ....###.####..', '1 ...####.####..', '1 ...###..####..', '1 ..####..####..', '1 ..###...####..', '1 .####...####..', '1 .###....####..', '4 ##############', '4 ........####..')
    '2' = Expand-Glyph ($round + '2 ####......####', '2 ..........####', '1 .........#####', '1 ........#####.', '1 .......#####..', '1 ......#####...', '1 .....#####....', '1 ....#####.....', '1 ...#####......', '1 ..#####.......', '4 ##############')
}
# Body, lit edge, shaded edge
$usual = @('gold', '#ffef9e', '#c99700'), @('deepskyblue', '#a5e6ff', '#0086b8'), @('tomato', '#ffab99', '#c23a22')
$dark = '#3d3d3d', '#525252', '#2a2a2a'
$word = 'CASSIAN42'
$cell = 5; $left = 49; $top = 92; $pitch = 84
$loop = 7.5; $hop = 0.4 / $loop * 100

# Letter hit by each landing and where on it, in pixels (twice on the N)
$lands = @(0, 35), @(1, 35), @(2, 35), @(3, 35), @(4, 35), @(5, 35), @(6, 10), @(6, 60), @(7, 48), @(8, 35)
$xs = @(-30)
foreach ($p in $lands) { $xs += $left + $p[0] * $pitch + $p[1] }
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

# The usual banner, the legendary one, then one per holiday
. (Join-Path $PSScriptRoot 'party.ps1')
foreach ($kind in @('usual', 'rare') + $parties) {
$party = if ($kind -is [hashtable]) { $kind } else { $null }
$tones = if ($party) { $party.tones } else { $usual }
$css = @"
.t{shape-rendering:crispEdges}
.x{transform:translateX(-30px);animation:bx ${loop}s linear infinite}
.y{animation:by ${loop}s linear infinite}
.r{animation:br ${loop}s linear infinite}
@keyframes bx{$kx}
@keyframes by{$ky}
@keyframes br{$kr}
"@
$body = ''; $shapes = ''
$frame = "<rect x=`".5`" y=`".5`" width=`"839`" height=`"229`" rx=`"4`" fill=`"$bg`" stroke=`"#333`"/>`n"
if ($party) { $frame = '' }
$extra = @{}
for ($l = 0; $l -lt $word.Length; $l++) {
    $glyph = $font[[string]$word[$l]]
    $masks = @(@(), @(), @())
    for ($y = 0; $y -lt 20; $y++) {
        $line = '', '', ''
        for ($x = 0; $x -lt 14; $x++) {
            $tone = -1
            if ($glyph[$y][$x] -eq '#') {
                $tone = 0
                if ($y -eq 19 -or $glyph[$y + 1][$x] -ne '#') { $tone = 2 }
                if ($y -eq 0 -or $glyph[$y - 1][$x] -ne '#') { $tone = 1 }
            }
            foreach ($t in 0..2) { $line[$t] += $(if ($t -eq $tone) { '#' } else { '.' }) }
        }
        foreach ($t in 0..2) { $masks[$t] += $line[$t] }
    }
    $extra[$l] = if ($party) { Get-Drip $glyph $l $party ($left + $l * $pitch) $top $cell } else { '' }
    $at = @(); for ($i = 0; $i -lt $lands.Count; $i++) { if ($lands[$i][0] -eq $l) { $at += ($i + 1) * $hop } }
    $dip = '0%{transform:translateY(0)}'
    foreach ($p in $at) {
        $dip += "$(Format-Pct $p)%{transform:translateY(0)}$(Format-Pct ($p + 0.9))%{transform:translateY(6px)}$(Format-Pct ($p + 3))%{transform:translateY(0)}"
    }
    $css += "`n.d$l{animation:d$l ${loop}s linear infinite}@keyframes d$l{${dip}100%{transform:translateY(0)}}"
    $body += "<g class=`"t d$l`">"
    foreach ($t in 0..2) {
        $color = $tones[$l % 3][$t]
        $css += "`n.l$l$t{fill:$color;animation:c$l$t ${loop}s linear infinite}@keyframes c$l$t{0%,$(Format-Pct $at[0])%{fill:$($dark[$t])}$(Format-Pct ($at[0] + 0.2))%,93%{fill:$color}97%,100%{fill:$($dark[$t])}}"
        $shapes += "<path id=`"g$l$t`" d=`"$(Get-PixelPath $masks[$t] ($left + $l * $pitch) $top $cell)`"/>"
        $body += "<use class=`"l$l$t`" href=`"#g$l$t`"/>"
    }
    $body += "$($extra[$l])</g>`n"
}
# The cube, 13x13
$cube = @('.wwwwwwwwwww.', 'wwwwwwwwwwwws', 'wwwwwwwwwwwws', 'wwkkwwwwkkwws', 'wwkkwwwwkkwws', 'wwkkwwwwkkwws', 'wwwwwwwwwwwws', 'wpwwkwwkwwpws', 'wppwwkkwwppws', 'wwwwwwwwwwwws', 'wwwwwwwwwwwws', 'wwwwwwwwwwwws', '.sssssssssss.')
$face = "<path fill=`"orange`" d=`"M-11-13h22v2h2v22h-2v2h-22v-2h-2v-22h2z`"/>"
foreach ($c in @('s', '#bd7a00'), @('k', $bg), @('p', 'tomato')) {
    $face += "<path fill=`"$($c[1])`" d=`"$(Get-PixelPath ($cube | ForEach-Object { ($_ -creplace "[^$($c[0])]", '.').Replace($c[0], '#') }) -13 -13 2)`"/>"
}
if ($party) { $face += -join (Get-Sprite $pics[$party.hat] -13 (-13 - 2 * (Get-Rows $party.hat)) 2) }
$body += "<g transform=`"translate(0 $($top - 13))`"><g class=`"x`"><g class=`"y`"><g class=`"r`">$face</g></g></g></g>"
. (Join-Path $PSScriptRoot $(if ($kind -eq 'rare') { 'rare.ps1' } else { 'secret.ps1' }))
if ($party) {
    $css, $body = Get-PartyBanner $party $css $body
    Save-Svg "banner-$($party.name).svg" 840 $tall 'Cassian42' $css $body
}
else { Save-Svg $(if ($kind -eq 'rare') { 'banner-rare.svg' } else { 'banner.svg' }) 840 230 'Cassian42' $css $body }
}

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

# Put a hash of each image in its file name: GitHub's image server keeps old copies for 5 minutes and ignores ?v=
$readme = Join-Path $PSScriptRoot 'README.md'
$text = [IO.File]::ReadAllText($readme)
foreach ($f in Get-ChildItem $out -Filter *.svg | Where-Object { $_.Name -notmatch '\.[0-9a-f]{8}\.svg$' }) {
    $named = "$($f.BaseName).$((Get-FileHash $f.FullName -Algorithm SHA256).Hash.Substring(0, 8).ToLower()).svg"
    Get-ChildItem $out -Filter "$($f.BaseName).*.svg" | Where-Object { $_.Name -match "^$($f.BaseName)\.[0-9a-f]{8}\.svg$" } | Remove-Item
    Move-Item $f.FullName (Join-Path $out $named)
    $text = $text -replace "assets/$($f.BaseName)(\.[0-9a-f]{8})?\.svg(\?v=\w+)?`"", "assets/$named`""
}
[IO.File]::WriteAllText($readme, (Set-Banner $text), (New-Object Text.UTF8Encoding $false))

Get-ChildItem $out | Select-Object Name, Length
