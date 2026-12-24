# The secret of the banner. Loaded by build.ps1 inside the banner section.
# Once every 2 minutes: the normal show runs ten times (75 s), then this one runs for 15 s, then the normal one again.
$total = 120; $start = $loop * 10
function Get-Time([double]$s) { "$(Format-Pct (($start + $s) / $total * 100))%" }

$css += @"

.main{animation:sm ${total}s step-end infinite}@keyframes sm{0%{opacity:1}$(Get-Time 0){opacity:0}$(Get-Time 15){opacity:1}}
.secret{opacity:0;animation:ss ${total}s step-end infinite}@keyframes ss{0%{opacity:0}$(Get-Time 0){opacity:1}$(Get-Time 15){opacity:0}}
"@
$secret = ''

# Stars, in three groups that twinkle in turn
$random = New-Object Random 42
$stars = '', '', ''
for ($i = 0; $i -lt 42; $i++) {
    $sx = $random.Next(6, 416) * 2; $sy = if ($i % 4) { $random.Next(4, 44) * 2 } else { $random.Next(99, 111) * 2 }
    $stars[$i % 3] += "M$sx ${sy}h2v2h-2z"
}
$css += "`n.sky{opacity:0;animation:sky ${total}s step-end infinite}@keyframes sky{0%{opacity:0}$(Get-Time 2.4){opacity:1}$(Get-Time 14.4){opacity:0}}"
$css += "`n.st{fill:white;animation:st 1.5s step-end infinite}@keyframes st{0%{fill:white}66%{fill:#555}}"
$secret += '<g class="sky t">'
foreach ($i in 0..2) { $secret += "<path class=`"st`" style=`"animation-delay:-$($i * 5)00ms`" d=`"$($stars[$i])`"/>" }
$secret += "</g>`n"

# Letters: the cube lights the first five, then only 42 stays on
$answer = 'limegreen', '#aef0ae', '#1c7c1c'
for ($l = 0; $l -lt $word.Length; $l++) {
    $secret += '<g class="t">'
    foreach ($t in 0..2) {
        $k = "0%{fill:$($dark[$t])}"
        if ($l -lt 5) { $k += "$(Get-Time (0.4 + $l * 0.4)){fill:$($tones[$l % 3][$t])}$(Get-Time (7.2 + $l * 0.08)){fill:$($dark[$t])}" }
        elseif ($l -ge 7) {
            foreach ($s in 7.7, 7.9, 8.2) { $k += "$(Get-Time $s){fill:$($answer[$t])}"; if ($s -lt 8.2) { $k += "$(Get-Time ($s + 0.1)){fill:$($dark[$t])}" } }
            $k += "$(Get-Time 14.4){fill:$($dark[$t])}"
        }
        $css += "`n.s$l$t{fill:$($dark[$t]);animation:s$l$t ${total}s step-end infinite}@keyframes s$l$t{$k}"
        $secret += "<use class=`"s$l$t`" href=`"#g$l$t`"/>"
    }
    $secret += "$($extra[$l])</g>`n"
}

# Beam, then the saucer that takes the cube away
$css += "`n.beam{opacity:0;animation:beam ${total}s step-end infinite}@keyframes beam{0%{opacity:0}$(Get-Time 4.5){opacity:.5}$(Get-Time 4.6){opacity:0}$(Get-Time 4.7){opacity:.5}$(Get-Time 6.5){opacity:0}}"
$beam = ''
for ($i = 0; $i -lt 7; $i++) { $bw = 24 + $i * 6; $beam += "M$(420 - $bw / 2) $(36 + $i * 8)h${bw}v8h-${bw}z" }
$secret += "<path class=`"beam t`" fill=`"palegreen`" d=`"$beam`"/>`n"

$sx = "0%{transform:translateX(-30px)}$(Get-Time 0){transform:translateX(-30px)}"
$sr = "0%{transform:rotate(0)}$(Get-Time 0.4){transform:rotate(0)}"
$sy = "0%{transform:translateY(0)}"
for ($i = 0; $i -lt 5; $i++) {
    $sx += "$(Get-Time (($i + 1) * 0.4)){transform:translateX($($left + $i * $pitch + 35)px)}"
    if ($i) { $sr += "$(Get-Time (($i + 1) * 0.4)){transform:rotate($(90 * $i)deg)}" }
    $sy += "$(Get-Time ($i * 0.4)){transform:translateY(0);animation-timing-function:cubic-bezier(.33,.67,.67,1)}$(Get-Time ($i * 0.4 + 0.2)){transform:translateY(-46px);animation-timing-function:cubic-bezier(.33,0,.67,.33)}"
}
$sx += '100%{transform:translateX(420px)}'
$sr += "$(Get-Time 4.8){transform:rotate(360deg)}$(Get-Time 6.4){transform:rotate(720deg)}100%{transform:rotate(720deg)}"
$sy += "$(Get-Time 2){transform:translateY(0)}$(Get-Time 4.8){transform:translateY(0) scale(1)}$(Get-Time 6.4){transform:translateY(-50px) scale(.2)}100%{transform:translateY(-50px) scale(0)}"
$css += "`n.sx{animation:sx ${total}s linear infinite}@keyframes sx{$sx}`n.sy{animation:sy ${total}s linear infinite}@keyframes sy{$sy}`n.sr{animation:sr ${total}s linear infinite}@keyframes sr{$sr}"
$css += "`n.gone{animation:gone ${total}s step-end infinite}@keyframes gone{0%{opacity:1}$(Get-Time 6.4){opacity:0}}"
$secret += "<g class=`"gone`" transform=`"translate(0 $($top - 13))`"><g class=`"sx`"><g class=`"sy`"><g class=`"sr`">$face</g></g></g></g>`n"
$css += "`n.hey{opacity:0;animation:hey ${total}s step-end infinite}@keyframes hey{0%{opacity:0}$(Get-Time 3.4){opacity:1}$(Get-Time 4.7){opacity:0}}"
$secret += "<path class=`"hey t`" fill=`"gold`" d=`"M440 62h5v14h-5zM440 81h5v5h-5z`"/>`n"

$css += "`n.fly{transform:translateX(480px);animation:fly ${total}s infinite}@keyframes fly{0%,$(Get-Time 2.6){transform:translate(480px,0);animation-timing-function:cubic-bezier(.2,.7,.3,1)}$(Get-Time 4.3){transform:translate(0,0);animation-timing-function:linear}$(Get-Time 6.8){transform:translate(0,0);animation-timing-function:cubic-bezier(.7,0,1,.6)}$(Get-Time 7.4),100%{transform:translate(-520px,-30px)}}"
$css += "`n.bob{animation:bob .8s step-end infinite}@keyframes bob{0%{transform:translateY(0)}50%{transform:translateY(3px)}}"
$css += "`n.lamp{animation:lamp .6s step-end infinite}@keyframes lamp{0%{fill:gold}50%{fill:tomato}}"
$ship = '........ccccc........', '......ccccccccc......', '.....ccccccccccc.....', '..ggggggggggggggggg..', 'ggggggggggggggggggggg', 'ddd.dddddd.dddddd.ddd', '...ddddddddddddddd...', '.......ddddddd.......'
$secret += '<g class="fly"><g class="bob t">' + (Get-Art $ship @{ c = 'skyblue'; g = 'silver'; d = 'dimgray' } 389 12 3) +
    "<path class=`"lamp`" d=`"M398 27h3v3h-3zM419 27h3v3h-3zM440 27h3v3h-3z`"/></g></g>`n"

# Large friendly letters, one at a time
$small = @{
    'D' = '####.', '#...#', '#...#', '#...#', '#...#', '#...#', '####.'
    'O' = '.###.', '#...#', '#...#', '#...#', '#...#', '#...#', '.###.'
    'N' = '#...#', '##..#', '#.#.#', '#.#.#', '#..##', '#...#', '#...#'
    "'" = '..#..', '..#..', '.#...', '.....', '.....', '.....', '.....'
    'T' = '#####', '..#..', '..#..', '..#..', '..#..', '..#..', '..#..'
    'P' = '####.', '#...#', '#...#', '####.', '#....', '#....', '#....'
    'A' = '.###.', '#...#', '#...#', '#####', '#...#', '#...#', '#...#'
    'I' = '#####', '..#..', '..#..', '..#..', '..#..', '..#..', '#####'
    'C' = '.####', '#....', '#....', '#....', '#....', '#....', '.####'
}
$phrase = "DON'T PANIC"
for ($i = 0; $i -lt $phrase.Length; $i++) {
    if ($phrase[$i] -eq ' ') { continue }
    $css += "`n.w$i{opacity:0;animation:w$i ${total}s step-end infinite}@keyframes w$i{0%{opacity:0}$(Get-Time (8.8 + $i * 0.14)){opacity:1}$(Get-Time 14.2){opacity:0}}"
    $secret += "<path class=`"w$i t`" fill=`"limegreen`" d=`"$(Get-PixelPath $small[[string]$phrase[$i]] (290 + $i * 24) 38 4)`"/>"
}
$body = "$frame<defs>$shapes</defs>`n<g class=`"main`">$body</g>`n<g class=`"secret`">$secret</g>"
