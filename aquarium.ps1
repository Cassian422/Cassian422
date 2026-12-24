# The empty aquarium and the shapes of the fish. Loaded by build.ps1; place/fish.ps1 puts the people in.
# M S L are the colors of each fish: main, shade, second color. They all look to the right.
$fishes = [ordered]@{
clown = @'
.......SSS.....
M....MMMMMM....
MM.MMMLLMMMM...
MMMMMMLLMMwkMM.
.MMMMMLLMMMMMMM
MMMMMMLLMMMMMM.
MM.MMMLLMMMM...
M....SSSSSS....
.......SS......
'@
angel = @'
....SS.......
.....MMS.....
......MMM....
M....MMMMM...
MM..LMMLMMM..
.MMMLMMLMwkM.
..MMLMMLMMMMM
.MMMLMMLMMMM.
MM..LMMLMMM..
M....MMMMM...
......MMM....
.....MMS.....
....SS.......
'@
tang = @'
......SSSS.....
M...MMMMMMMM...
MM.MMMMMMMMMM..
MMMMLLLLMMwkMM.
.MMLLMMLLMMMMMM
MMMMLLLLMMMMMM.
MM.MMMMMMMMMM..
M...MMMMMMMM...
......SSSS.....
'@
long = @'
..........SS........
M......MMMMMMMMMM...
MMM.MMMMMMMMMMMwkMM.
.MMMMLLLLLLLLMMMMMMM
MMM.MMMMMMMMMMMMMM..
M......SSSSSSSS.....
..........SS........
'@
tetra = @'
M...MMMM...
MMMMMMwkM..
.MMLLLLLMMM
MMMMMMMMM..
M...SSSS...
'@
veil = @'
.......SSS......
LL...MMMMMM.....
LLL.MMMMMMMMM...
.LLMMMLMLMMwkM..
..LMMMMLMLMMMMM.
.LLMMMLMLMMMMM..
LLL.MMMMMMMMM...
LL...MMMMMM.....
L.....SS.S......
'@
puffer = @'
.....L..L..L....
...L.MMMMMM.L...
....MMMMMMMM....
M..MMSMMSMMwwM..
MMMMMMMMMMMwkMM.
.MMMSMMSMMMMMMMM
MMMMMMMMMMMMMkM.
M..MwwwwwwwwwM..
....wwwwwwww....
...L.wwwwww.L...
.....L..L..L....
'@
turtle = @'
.....SSSSSS.......
...SSLSSLSSS......
..SLSSLSSLSSS.MMM.
.SSSLSSLSSLSSMMwkM
MMSSSSSSSSSSSMMMMM
..MMMMMMMMMMM.MMM.
...MMM....MMM.....
..MMM......MMM....
'@
jelly = @'
...MMMMMM...
..MMLMMMMM..
.MMLMMMMMMM.
.MMMMMMMMMM.
.MMMkMMMkMM.
.SSSSSSSSSS.
..L.M.L.M...
..L.M.L.M...
...L.M.L.M..
...L.M.L.M..
..L.M...M...
....M..M....
'@
angler = @'
.......SSSSS....
......S.....S...
.....S......yy..
M...MMMMMMM.yy..
MM.MMMMMMMMM....
MMMMMMMMMwkMM...
.MMMSMMMMMMMMM..
MMMMMMMMMwMwMw..
MM.MMMMMMkkkk...
M...MMMMMMwMwMw.
......MMMMMMMM..
.......SS.......
'@
shark = @'
...........MM..............
..........MMM..............
M........MMMM..............
MM.....MMMMMMMMMMMM........
MMM..MMMMMMMMMMMMMMMMMM....
.MMMMMMMMMMMMMMMSMSMwkMMM..
..MMMMMMMMMMMMMMSMSMMMMMMMM
.MMMMLLLLLLLLLLLLLLLLkkkLL.
MMM....LLLLLMMMLLLLLLLLL...
MM...........MMM...........
M.............MM...........
'@
}
$castle = @'
.........r........
.........rrr......
.........rr.......
.........d........
I.I.I...III...I.I.
IIIII..IIIII..IIII
IiiiI..IiiiI..IiiI
IiKiI..IiKiI..IKiI
IiKiIIIIiKiIIIIKiI
IiiiiiiiiiiiiiiiiI
IiiiiiiiKKKiiiiiiI
IiiiiiiKKKKKiiiiiI
IiiiiiiKKKKKiiiiiI
IiiiiiiKKKKKiiiiiI
'@
$snorkel = @'
rw............
rr............
rr............
rr............
rr............
rrcccccccccccc
rrc..........c
rrc..........c
rrc..........c
rrcccccccccccc
rr............
.rrrr.........
'@

# The mascot of Claude Code, it walks on the sand
$palette['x'] = '#d97757'
$claude = @'
..xxxxxxxxxxxxx..
..xxxxxxxxxxxxx..
..xxkxxxxxxxkxx..
..xxkxxxxxxxkxx..
xxxxxxxxxxxxxxxxx
xxxxxxxxxxxxxxxxx
..xxxxxxxxxxxxx..
..xxxxxxxxxxxxx..
'@
$claudeA = "..x.x.......x.x..`n..x.x.......x.x.."
$claudeB = "...x.x.....x.x...`n...x.x.....x.x..."

# The colors of a fish come from outside, so they are classes here
$inks = @{ M = 'class="m"'; S = 'class="s"'; L = 'class="l"' }
function Get-Fish([string]$art, [int]$tail) {
    $rows = @($art.Replace("`r", '') -split "`n"); $wide = ($rows | Measure-Object Length -Maximum).Maximum
    foreach ($frame in 0, 1) {
        $now = @($rows | ForEach-Object { $_.PadRight($wide, '.').ToCharArray() | ForEach-Object -Begin { $line = @() } -Process { $line += $_ } -End { , $line } })
        # Second drawing: the tail is narrower, as if it was turning
        if ($frame) { for ($x = 0; $x -lt $tail; $x++) {
            $on = @(0..($rows.Count - 1) | Where-Object { $now[$_][$x] -ne '.' })
            if ($on.Count -gt 2) { $now[$on[0]][$x] = '.'; $now[$on[-1]][$x] = '.' }
        } }
        $paths = New-Object 'Collections.Generic.Dictionary[string,string]'
        for ($y = 0; $y -lt $rows.Count; $y++) {
            foreach ($m in [regex]::Matches((-join $now[$y]), '([^.])\1*')) {
                $k = $m.Value.Substring(0, 1); $n = $m.Length * 3
                $d = "M$(($m.Index - $wide / 2) * 3) $(($y - $rows.Count / 2) * 3)h${n}v3h-${n}z"
                if ($paths.ContainsKey($k)) { $paths[$k] += $d } else { $paths[$k] = $d }
            }
        }
        $all = -join $(foreach ($k in $paths.Keys) { $ink = if ($inks.ContainsKey($k) -and 'MSL'.Contains($k)) { $inks[$k] } else { "fill=`"$($palette[$k])`"" }; "<path $ink d=`"$($paths[$k])`"/>" })
        "<g class=`"$(if ($frame) { 'fb' } else { 'fa' })`">$all</g>"
    }
}

$css = @'
.t{shape-rendering:crispEdges}
.m{fill:var(--m)}.s{fill:var(--s)}.l{fill:var(--l)}
.fa{animation:fa .6s step-end infinite}@keyframes fa{0%{opacity:1}50%{opacity:0}}
.fb{opacity:0;animation:fb .6s step-end infinite}@keyframes fb{0%{opacity:0}50%{opacity:1}}
.go{transform:translateX(var(--a));animation:go var(--t) var(--d) ease-in-out infinite}@keyframes go{0%,100%{transform:translateX(var(--a))}48%,51%{transform:translateX(var(--b))}98%{transform:translateX(var(--a))}}
.turn{animation:turn var(--t) var(--d) step-end infinite}@keyframes turn{0%{transform:scaleX(1)}49.5%{transform:scaleX(-1)}99%{transform:scaleX(1)}}
.bob{animation:bob 4s var(--d) ease-in-out infinite alternate}@keyframes bob{0%{transform:translateY(-7px)}100%{transform:translateY(7px)}}
.air{opacity:0;animation:air 7s linear infinite}@keyframes air{0%{transform:translateY(0);opacity:1}95%{opacity:1}100%{transform:translateY(-235px);opacity:0}}
.tw{animation:tw 1s step-end infinite}@keyframes tw{0%{opacity:1}50%{opacity:.3}}
text{font:600 11px 'Segoe UI',system-ui,-apple-system,Helvetica,Arial,sans-serif;fill:white;text-anchor:middle}
'@
$defs = ''
foreach ($k in $fishes.Keys) { $defs += "<g id=`"$k`">$(-join (Get-Fish $fishes[$k] $(if ($k -in 'jelly', 'turtle') { 0 } else { 4 })))</g>`n" }
$defs += "<g id=`"diver`"><g transform=`"translate(-19.5 -19.5)`">$(Get-Sprite $pics.cube 0 0 3 'M>o S>O p>r')$(Get-Sprite $snorkel -6 -15 3)</g></g>`n"
$defs += "<g id=`"claude`"><g transform=`"translate(-25.5 -15)`">$(Get-Sprite $claude 0 0 3)$(Get-Turns (Get-Sprite $claudeA 0 24 3) (Get-Sprite $claudeB 0 24 3))</g></g>`n"
# Stars around the legendary fish
$defs += "<g id=`"shine`" fill=`"white`"><path class=`"tw`" d=`"M-48-18h3v3h-3zM40-21h3v3h-3zM6 21h3v3h-3z`"/><path class=`"tw`" style=`"animation-delay:-.5s`" d=`"M-20-24h3v3h-3zM45 12h3v3h-3zM-39 18h3v3h-3z`"/></g>"

$water = '#0f3554'
$deep = ''
$random = New-Object Random 5
for ($i = 0; $i -lt 46; $i++) { $w = 6 * $random.Next(2, 9); $deep += "M$(6 * $random.Next(0, 132)) $(36 + 6 * $random.Next(0, 34))h${w}v3h-${w}z" }
$ground = Get-Ground @{ body = '#b08d57'; edge = 'burlywood'; dots = '#8f6f40'; down = 62 }
$weeds = -join (@(16, 4), @(52, 3), @(210, 3), @(352, 4), @(392, 3), @(560, 3), @(596, 4), @(742, 3) | ForEach-Object { Get-Turns (Get-Standing 'weedA' $_[0] (268 + $_[0] % 7) $_[1]) (Get-Standing 'weedB' $_[0] (268 + $_[0] % 7) $_[1]) })
$pics.castle = $castle
$decor = (Get-Standing 'castle' 634 274 4) + (Get-Standing 'chest' 112 280 4) + (Get-Standing 'coral' 268 272 4) + (Get-Standing 'coral' 786 274 4 'p>v') + (Get-Standing 'star' 470 284 3) + (Get-Standing 'star' 206 286 2 'o>r')
$air = ''
foreach ($b in @(140, 0, 'bubble'), @(152, 1.3, 'tinybubble'), @(134, 2.9, 'tinybubble'), @(146, 4.4, 'bubble'), @(500, 0.8, 'tinybubble'), @(506, 3.6, 'bubble'), @(712, 2.1, 'bubble'), @(704, 5.2, 'tinybubble')) { $air += "<g class=`"air`" style=`"animation-delay:-$($b[1])s`">$(Get-Sprite $pics[$b[2]] $b[0] 246 3)</g>" }
$waves = -join (0, 216, 432, 648 | ForEach-Object { Get-Sprite $pics.wave $_ 0 6 })
$body = "<defs>$defs<clipPath id=`"box`"><rect width=`"840`" height=`"300`" rx=`"4`"/></clipPath></defs>`n<g clip-path=`"url(#box)`"><g class=`"t`"><rect width=`"840`" height=`"300`" fill=`"$water`"/><path fill=`"#143f63`" d=`"$deep`"/>$ground<path fill=`"#b08d57`" d=`"M0 288h840v12h-840z`"/>$decor$weeds</g>`n<!--fish-->`n<g class=`"t`">$air$waves</g></g><rect x=`"1`" y=`"1`" width=`"838`" height=`"298`" rx=`"3`" fill=`"none`" stroke=`"#5b7f99`" stroke-width=`"2`"/>"
Save-Svg 'aquarium.svg' 840 300 'Aquarium' $css $body
