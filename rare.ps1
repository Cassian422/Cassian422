# The legendary secret: a black hole eats the name. Loaded by build.ps1 instead of secret.ps1 for assets/banner-rare.svg.
# One day out of 42 gets this banner, see place/holiday.ps1.
$total = 45; $start = 15; $long = 22.5
function Get-Time([double]$s) { "$(Format-Pct (($start + $s) / $total * 100))%" }
$hx = 420; $hy = 114   # center of the hole

$css += @"

.main{animation:sm ${total}s step-end infinite}@keyframes sm{0%{opacity:1}$(Get-Time 0){opacity:0}$(Get-Time $long){opacity:1}}
.secret{opacity:0;animation:ss ${total}s step-end infinite}@keyframes ss{0%{opacity:0}$(Get-Time 0){opacity:1}$(Get-Time $long){opacity:0}}
"@
$secret = ''
$random = New-Object Random 4242
# Shown only between two moments
$script:shows = 0
function Get-Show([double]$from, [double]$to, [string]$what, [string]$more = '') {
    $n = $script:shows++
    $script:css += "`n.v$n{opacity:0;animation:v$n ${total}s step-end infinite}@keyframes v$n{0%{opacity:0}$(Get-Time $from){opacity:1}$(Get-Time $to){opacity:0}}"
    "<g class=`"v$n t`"$more>$what</g>`n"
}

# Stars
$stars = '', '', ''
for ($i = 0; $i -lt 66; $i++) { $stars[$i % 3] += "M$($random.Next(3, 277) * 3) $($random.Next(2, 75) * 3)h2v2h-2z" }
$css += "`n.st{fill:white;animation:st 1.5s step-end infinite}@keyframes st{0%{fill:white}66%{fill:#555}}"
$secret += Get-Show 0.8 21.8 (-join (0..2 | ForEach-Object { "<path class=`"st`" style=`"animation-delay:-$($_ * 5)00ms`" d=`"$($stars[$_])`"/>" }))

# Dust that falls into the hole
$dust = ''
for ($i = 0; $i -lt 46; $i++) {
    $a = $random.NextDouble() * 2 * [math]::PI; $far = $random.Next(150, 430)
    $dust += "<path class=`"du`" style=`"--x:$([int]([math]::Cos($a) * $far))px;--y:$([int]([math]::Sin($a) * $far * 0.45))px;animation-delay:-$($random.Next(0, 160))0ms`" fill=`"$(('orange', 'gold', 'white', 'mediumorchid')[$i % 4])`" d=`"M0 0h3v3h-3z`"/>"
}
$css += "`n.du{animation:du 1.6s cubic-bezier(.6,0,1,.7) infinite}@keyframes du{0%{transform:translate(var(--x),var(--y));opacity:0}15%{opacity:1}100%{transform:translate(0,0);opacity:1}}"
$secret += Get-Show 2.2 8.7 "<g transform=`"translate($hx $hy)`">$dust</g>"

# The hole: a black ball, its ring of light, and a disk seen almost from the side.
# The disk is cut in four sets of pixels that dim in turn, so it seems to spin.
$disk = @{}; $halo = ''; $ball = ''
for ($y = -40; $y -le 40; $y++) {
    for ($x = -46; $x -le 46; $x++) {
        $round = [math]::Sqrt($x * $x + $y * $y)
        $at = "M$($x * 3) $($y * 3)h3v3h-3z"
        if ($round -le 12) { $ball += $at }
        elseif ($round -le 13.4) { $halo += $at }
        $flat = [math]::Sqrt($x * $x + $y * $y * 14)
        $arch = $round -gt 14.4 -and $round -lt 18.5 -and $y -lt 2
        if (($flat -gt 17 -and $flat -lt 45) -or $arch) {
            $deep = if ($arch -and -not ($flat -gt 17 -and $flat -lt 45)) { 18 + ($round - 14.4) * 5 } else { $flat }
            if ($deep -gt 34 -and $random.Next(100) -lt ($deep - 34) * 7) { continue }
            $color = if ($deep -lt 21) { 'white' } elseif ($deep -lt 26) { 'khaki' } elseif ($deep -lt 31) { 'gold' } elseif ($deep -lt 37) { 'orange' } elseif ($deep -lt 41) { 'tomato' } else { 'mediumorchid' }
            $turn = [math]::Atan2($y * 3.74, $x) / (2 * [math]::PI) * 8 + $deep / 6
            $set = [int](([math]::Floor($turn) % 4 + 4) % 4)
            $side = if ($y -ge 0 -and -not ($arch -and $flat -le 17)) { 'front' } else { 'back' }
            $disk["$side $set $color"] += $at
        }
    }
}
function Get-Disk($side) { foreach ($k in $disk.Keys | Sort-Object) { $s, $q, $c = $k -split ' '; if ($s -eq $side) { "<path class=`"sp`" style=`"animation-delay:-$([int]$q * 2)00ms`" fill=`"$c`" d=`"$($disk[$k])`"/>" } } }
$css += "`n.sp{animation:sp .8s step-end infinite}@keyframes sp{0%{opacity:1}25%{opacity:.8}50%{opacity:.45}75%{opacity:.8}}"
$css += "`n.hole{transform:scale(0);animation:hole ${total}s linear infinite}@keyframes hole{0%,$(Get-Time 1.6){transform:scale(0);animation-timing-function:cubic-bezier(.2,.8,.3,1)}$(Get-Time 3.4){transform:scale(.7);animation-timing-function:linear}$(Get-Time 8.4){transform:scale(1.15);animation-timing-function:cubic-bezier(.7,0,1,.5)}$(Get-Time 9.1),100%{transform:scale(0)}}"
$hole = "<g transform=`"translate($hx $hy) rotate(-8)`"><g class=`"hole t`">$(-join (Get-Disk 'back'))<path d=`"$ball`"/><path fill=`"white`" d=`"$halo`"/>$(-join (Get-Disk 'front'))</g></g>`n"

# The letters light up, lean towards the hole, then fall in, the nearest first
$order = 4, 3, 5, 2, 6, 1, 7, 0, 8
$letters = ''; $golden = ''
$rich = 'gold', '#fff3b0', '#c99700'
for ($l = 0; $l -lt $word.Length; $l++) {
    $cx = $left + $l * $pitch + 35; $cy = $top + 50
    $dx = $hx - $cx; $dy = $hy - $cy
    $in = 3.4 + [array]::IndexOf($order, $l) * 0.42
    $spin = if ($dx -lt 0) { -540 } else { 540 }
    $css += "`n.e$l{transform-origin:${cx}px ${cy}px;animation:e$l ${total}s linear infinite}@keyframes e$l{0%,$(Get-Time 2.2){transform:none;animation-timing-function:ease-in}$(Get-Time $in){transform:translate($([int]($dx * 0.06))px,-4px) rotate($([int]($spin / 90))deg) scale(1);animation-timing-function:cubic-bezier(.5,0,.9,.6)}$(Get-Time ($in + 1.15)){transform:translate(${dx}px,${dy}px) rotate(${spin}deg) scale(.02)}$(Get-Time ($in + 1.16)),100%{transform:translate(${dx}px,${dy}px) scale(0)}}"
    $letters += "<g class=`"e$l t`">"
    foreach ($t in 0..2) {
        $css += "`n.s$l$t{fill:$($dark[$t]);animation:s$l$t ${total}s step-end infinite}@keyframes s$l$t{0%{fill:$($dark[$t])}$(Get-Time (0.5 + $l * 0.08)){fill:$($tones[$l % 3][$t])}}"
        $letters += "<use class=`"s$l$t`" href=`"#g$l$t`"/>"
    }
    $letters += "</g>`n"
    # Born again in gold
    $born = 9.7 + [array]::IndexOf($order, $l) * 0.05
    $css += "`n.o$l{transform-origin:${cx}px ${cy}px;transform:scale(0);animation:o$l ${total}s linear infinite}@keyframes o$l{0%,$(Get-Time $born){transform:translate(${dx}px,${dy}px) rotate($(-$spin)deg) scale(0);animation-timing-function:cubic-bezier(.2,1.25,.4,1)}$(Get-Time ($born + 1.3)),100%{transform:none}}"
    $k = '0%{opacity:0}'
    foreach ($s in 11.6, 14.6, 17.6, 20) { $k += "$(Get-Time ($s + $l * 0.09)){opacity:1}$(Get-Time ($s + $l * 0.09 + 0.18)){opacity:0}" }
    $css += "`n.z$l{opacity:0;animation:z$l ${total}s step-end infinite}@keyframes z$l{$k}"
    $metal = -join (0..2 | ForEach-Object { "<use fill=`"$($rich[$_])`" href=`"#g$l$_`"/>" })
    $shine = -join (0..2 | ForEach-Object { "<use href=`"#g$l$_`"/>" })
    $golden += "<g class=`"o$l t`">$metal<g class=`"z$l`" fill=`"#fffbe0`">$shine</g></g>`n"
}
# After the show the letters are dark again, like at the start of the usual one
$night = -join (0..8 | ForEach-Object { $l = $_; 0..2 | ForEach-Object { "<use fill=`"$($dark[$_])`" href=`"#g$l$_`"/>" } })
$secret += Get-Show 0 9.2 $letters

# The cube hops in, sees it, and cannot escape
$css += "`n.qx{animation:qx ${total}s linear infinite}@keyframes qx{0%,$(Get-Time 2.4){transform:translate(-30px,0)}$(Get-Time 2.8){transform:translate(84px,0)}$(Get-Time 3.2){transform:translate(168px,0)}$(Get-Time 5.6){transform:translate(168px,0);animation-timing-function:cubic-bezier(.5,0,.9,.6)}$(Get-Time 8.2),100%{transform:translate(${hx}px,$($hy - $top + 13)px)}}"
$css += "`n.qy{animation:qy ${total}s infinite}@keyframes qy{0%,$(Get-Time 2.4){transform:none;animation-timing-function:cubic-bezier(.33,.67,.67,1)}$(Get-Time 2.6){transform:translateY(-46px);animation-timing-function:cubic-bezier(.33,0,.67,.33)}$(Get-Time 2.8){transform:none;animation-timing-function:cubic-bezier(.33,.67,.67,1)}$(Get-Time 3){transform:translateY(-46px);animation-timing-function:cubic-bezier(.33,0,.67,.33)}$(Get-Time 3.2){transform:none}$(Get-Time 5.6){transform:none;animation-timing-function:ease-in}$(Get-Time 8.2),100%{transform:rotate(1080deg) scale(.05)}}"
$secret += Get-Show 2.4 8.2 "<g transform=`"translate(0 $($top - 13))`"><g class=`"qx`"><g class=`"qy`">$face</g></g></g>"
$secret += Get-Show 3.5 5.4 '<path fill="gold" d="M188 62h5v14h-5zM188 81h5v5h-5z"/>'
$secret += Get-Show 1.6 9.2 $hole

# Big bang
$rings = 24, 60, 105, 160, 225, 300, 385, 470
for ($i = 0; $i -lt $rings.Count; $i++) {
    $d = ''; $r = $rings[$i]; $size = 3 + 3 * [math]::Floor($i / 3); $n = [int](2 * [math]::PI * $r / ($size * 2.2))
    for ($q = 0; $q -lt $n; $q++) { $a = 2 * [math]::PI * $q / $n; $d += "M$($size * [math]::Round($r * [math]::Cos($a) / $size)) $($size * [math]::Round($r * [math]::Sin($a) / $size))h${size}v${size}h-${size}z" }
    $secret += Get-Show (9.6 + $i * 0.09) (9.6 + $i * 0.09 + 0.2) "<path transform=`"translate($hx $hy)`" fill=`"$(('white', 'khaki', 'gold', 'orange', 'orange', 'tomato', 'mediumorchid', 'rebeccapurple')[$i])`" d=`"$d`"/>"
}
$sparks = ''
for ($i = 0; $i -lt 70; $i++) {
    $a = $random.NextDouble() * 2 * [math]::PI; $far = $random.Next(160, 520); $size = 3 * $random.Next(1, 4)
    $sparks += "<path class=`"bg`" style=`"--x:$([int]([math]::Cos($a) * $far))px;--y:$([int]([math]::Sin($a) * $far * 0.6))px`" fill=`"$(('gold', 'white', 'orange', 'tomato', 'mediumorchid', 'deepskyblue')[$i % 6])`" d=`"M0 0h${size}v${size}h-${size}z`"/>"
}
$css += "`n.bg{animation:bg ${total}s infinite}@keyframes bg{0%,$(Get-Time 9.6){transform:none;animation-timing-function:cubic-bezier(.1,.7,.3,1)}$(Get-Time 11.9),100%{transform:translate(var(--x),var(--y))}}"
$secret += Get-Show 9.6 11.8 "<g transform=`"translate($hx $hy)`">$sparks</g>"
$secret += Get-Show 9.6 21.8 $golden
$secret += Get-Show 21.8 22.5 $night

# The cube is back with a crown and a rainbow, and writes one word
$tail = '', ''
$bands = 'tomato', 'orange', 'gold', 'limegreen', 'deepskyblue', 'mediumorchid'
foreach ($f in 0, 1) { for ($b = 0; $b -lt 6; $b++) { $d = ''; for ($s = 0; $s -lt 14; $s++) { $d += "M$(-16 - ($s + 1) * 18) $(-12 + $b * 4 + 3 * (($s + $f) % 2))h18v4h-18z" }; $tail[$f] += "<path fill=`"$($bands[$b])`" d=`"$d`"/>" } }
$css += "`n.fa{animation:fa .4s step-end infinite}@keyframes fa{0%{opacity:1}50%{opacity:0}}`n.fb{opacity:0;animation:fb .4s step-end infinite}@keyframes fb{0%{opacity:0}50%{opacity:1}}"
$css += "`n.cr{animation:cr ${total}s linear infinite}@keyframes cr{0%,$(Get-Time 12){transform:translateX(-30px)}$(Get-Time 15.4),100%{transform:translateX(1130px)}}"
$crown = @'
y.....y.....y
yy...yyy...yy
yyy.yyyyy.yyy
yyyyyyyyyyyyy
yryyycyyyryyy
YYYYYYYYYYYYY
'@
$secret += Get-Show 12 15.4 "<g transform=`"translate(0 54)`"><g class=`"cr`"><g class=`"fa`">$($tail[0])</g><g class=`"fb`">$($tail[1])</g>$face$(Get-Sprite $crown -13 -25 2)</g></g>"

$abc = @{
    'L' = '#....', '#....', '#....', '#....', '#....', '#....', '#####'
    'E' = '#####', '#....', '#....', '####.', '#....', '#....', '#####'
    'G' = '.####', '#....', '#....', '#..##', '#...#', '#...#', '.####'
    'N' = '#...#', '##..#', '#.#.#', '#.#.#', '#..##', '#...#', '#...#'
    'D' = '####.', '#...#', '#...#', '#...#', '#...#', '#...#', '####.'
    'A' = '.###.', '#...#', '#...#', '#####', '#...#', '#...#', '#...#'
    'R' = '####.', '#...#', '#...#', '####.', '#.#..', '#..#.', '#...#'
    'Y' = '#...#', '#...#', '.#.#.', '..#..', '..#..', '..#..', '..#..'
}
$prize = 'LEGENDARY'
$css += "`n.lg{animation:lg 1.2s ease-in-out infinite alternate}@keyframes lg{0%{transform:translateY(-4px)}100%{transform:translateY(4px)}}"
for ($i = 0; $i -lt $prize.Length; $i++) {
    $px = 262 + $i * 36
    $pass = 12 + ($px + 270) / 1160 * 3.4   # when the end of the rainbow goes by
    $secret += Get-Show $pass 21.6 "<path class=`"lg`" style=`"animation-delay:-$($i * 2)00ms`" fill=`"$($bands[$i % 6])`" d=`"$(Get-PixelPath $abc[[string]$prize[$i]] $px 38 5)`"/>"
}
$body = "$frame<clipPath id=`"box`"><rect x=`"1`" y=`"1`" width=`"838`" height=`"228`" rx=`"3`"/></clipPath><defs>$shapes</defs>`n<g class=`"main`">$body</g>`n<g clip-path=`"url(#box)`"><g class=`"secret`">$secret</g></g>"
