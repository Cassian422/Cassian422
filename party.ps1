# The drawings of the holidays. Loaded by build.ps1.
# Each holiday gives a banner (assets/banner-<name>.svg) and the scenery of the wall page (docs/party/<name>-*.svg).
# The dates are in docs/party/calendar.json.
$tall = 290          # height of a holiday banner
$strip = 170         # the ground of the wall page starts here
$partyOut = Join-Path $PSScriptRoot 'docs/party'

# One letter of the drawings = one color. 1 2 3 blink like fairy lights, 4 flickers like a candle.
$palette = New-Object 'Collections.Generic.Dictionary[string,string]'
foreach ($p in 'w white', 'W #b9cede', 'r tomato', 'R crimson', 'g forestgreen', 'G darkgreen', 'l limegreen', 'L yellowgreen', 'y gold', 'Y #c99700', 'o orange', 'O #c76a00',
    'b saddlebrown', 'B #5a2d0c', 't burlywood', 'n peru', 's peachpuff', 'k #121212', 'K black', 'd dimgray', 'D #3d3d3d', 'i silver', 'I gray', 'p hotpink', 'P #c2386f', 'q lightpink',
    'v mediumorchid', 'V rebeccapurple', 'c deepskyblue', 'C steelblue', 'u royalblue', 'U midnightblue', 'm mediumaquamarine', 'e khaki', 'E darkkhaki') { $a, $b = $p -split ' '; $palette[$a] = $b }

$pics = @{
tree = @'
.......y.......
......yyy......
.......y.......
......ggg......
.....gg1gg.....
....ggggggG....
......ggg......
.....2gggg.....
....ggggg3G....
...ggg1ggggG...
..GggggggggGG..
.....ggg2g.....
....3gggggg....
...gggg1gggg...
..gg2gggggg3g..
.gggggg3ggggGG.
GGggg1gggg2gGGG
......bbb......
......bbb......
'@
snowman = @'
...DDDDDD...
...DDDDDD...
...RRRRRR...
.DDDDDDDDDD.
...wwwwww...
..wwkwwkww..
..wwwwoooo..
..wwwwwwwW..
...wkkkwW...
..RRRRRRRR..
...wwwwRRW..
b.wwwkwRRwW.
.bwwwwwwwwWb
..wwwkwwwwW.
.wwwwwwwwwWW
.wwwwkwwwwWW
..wwwwwwwWW.
'@
present = @'
...y...y...
..y.y.y.y..
...yyyyy...
rrrrryrrrrr
RRRRRyRRRRR
.rrrryrrrr.
.rrrryrrrr.
.yyyyyyyyy.
.rrrryrrrr.
.RRRRyRRRR.
'@
cane = @'
..rww.
.w..rr
.r...w
.....w
.....r
.....r
.....w
.....w
.....r
.....r
.....w
'@
house = @'
...............nn...
.........ww....nn...
........wwww...nn...
.......wwwwww..nn...
......wwRRRRww.nn...
.....wwRRRRRRwwnn...
....wwRRRRRRRRww....
...wwRRRRRRRRRRww...
..wwRRRRRRRRRRRRww..
.wwRRRRRRRRRRRRRRww.
...bbbbbbbbbbbbbb...
...b444bbbbbb444b...
...b4b4bBBBBb4b4b...
...b444bBBBBb444b...
...bbbbbBByBbbbbb...
...bbbbbBBBBbbbbb...
...bbbbbBBBBbbbbb...
'@
penguin = @'
....RRR....
..wRRRRR...
..wwwwwww..
...DDwkDD..
...DDwwwoo.
...DDDwww..
..DDDwwwww.
.DDDDwwwww.
.DDDDwwwww.
DD.DDwwwww.
...DDwwww..
....DDww...
'@
penguinA = @'
...oo..oo..
'@
penguinB = @'
....oooo...
'@
sleigh = @'
..........RRR.............
.........RRRRR............
.......wwwwwww............
......ww.sksks............
.........sssss............
.........wwwwww...........
..nnn....wwwwww...........
.nnnnn..RRwwwRR...........
nnnnnnnRRRRRRRRRRss.......
nntnnnnRRRRRRRRR.......y..
nntnnnnRkkkykkkR......yyy.
.nntnnnrrrrrrrrrrrrrrrry..
.rrrrrrrrrrrrrrrrrrrrrr...
.ryyryyryyryyryyryyryrr...
..rrrrrrrrrrrrrrrrrrrr....
...RRRRRRRRRRRRRRRRRR.....
....i......i......i....ii.
..iiiiiiiiiiiiiiiiiiiiii..
'@
deerA = @'
..........t..t..
.........tt.tt..
..........ttt...
..........nnnn..
.........nnnknnr
.w.......nnnnnn.
.nnnnnnnnnnn....
..nnnnnnnnnn....
..nnnnnnnnn.....
..nn.....nnn....
.nn........nn...
nn...........n..
'@
deerB = @'
..........t..t..
.........tt.tt..
..........ttt...
..........nnnn..
.........nnnknnr
.w.......nnnnnn.
.nnnnnnnnnnn....
..nnnnnnnnnn....
..nnnnnnnnn.....
...nn...nn......
....nn.nn.......
.....n.n........
'@
pumpkin = @'
.......gg......
......gg.......
...oooOoOooo...
..oOooOoOooOoo.
.ooOooOoOooOooo
.oo44oooooo44oo
.o4444oooo4444o
.oooooo44oooooo
.o4oo4oooo4oo4o
.oo4444444444oo
..oOo444444Ooo.
...ooooOoooo...
'@
ghost = @'
....wwww....
..wwwwwwww..
.wwwwwwwwww.
.wwkkwwkkww.
.wwkkwwkkww.
.wwwwwwwwwww
wwwwwkkwwwww
wwwwwkkwwwWw
.wwwwwwwwWW.
.wwwwwwwwWW.
.wwwwwwwwWW.
.ww.www.wWW.
.w...w...W..
'@
batA = @'
v.....v.v.....v
vv....vvv....vv
vvvv.vvvvv.vvvv
.vvvvvyvyvvvvv.
..v.vvvvvvv.v..
.....v.v.......
'@
batB = @'
......v.v......
......vvv......
....vvvvvvv....
.vvvvvyvyvvvvv.
vvvvvvvvvvvvvvv
vv...v...v...vv
v.............v
'@
witch = @'
...........VV.............
..........VVV.............
.........VVVV.............
........VVVVVV............
........oooyoo............
......VVVVVVVVVV..........
.......rrlklll............
......rrrlllllll..........
......rr.lllRl............
.....rrVVVVVV.............
....VVVVVVVVVV............
...VVVVVVVVVVVVll.........
..VVVVVVVVVVV..ll.........
yy.VVVVVVVVVVV............
yyyyytttttttttttttttttttt.
yyyyyyVVVVVtttttttttttttt.
yyy......VVV..............
yy........VVV.............
..........ddd.............
'@
tomb = @'
...iiiii...
..iiiiiii..
.iiiidiiiI.
.iiiidiiiI.
.iidddddiI.
.iiiidiiiI.
.iiiidiiiI.
.iiiidiiiI.
.iiiiiiiiI.
.iiiiiiiiI.
IIIIIIIIIII
'@
manor = @'
.........V........
........VVV.......
.......VVVVV......
......VVVVVVV.....
.......ddddd......
.......d444d......
.......d444d......
..V....ddddd...V..
.VVV...ddddd..VVV.
VVVVVVVVVVVVVVVVVV
.dddddddddddddddd.
.d444dd4444dd444d.
.d444dd4444dd444d.
.d444dddddddd444d.
.dddddddddddddddd.
.dddddddkkddddddd.
.d444ddkkkkdd444d.
.d444ddkkykdd444d.
.ddddddkkkkdddddd.
'@
deadtree = @'
b......b....b
.b..b..bb..b.
.bb.b...b.bb.
..bbb...bbb..
...bb..bb....
....bbbb..bb.
.....bbb.bb..
.b...bbbbb...
..bb.bbb.....
...bbbbb.....
.....bbb.....
.....bbb.....
.....bbb.....
....bbbbb....
...bb.bb.bb..
'@
skeleton = @'
..wwwwww..
.wwwwwwww.
.wwkkwwkk.
.wwkkwwkk.
.wwwwkkww.
..wwwwww..
...wkwkw..
....ww....
.wwwwwwww.
.w.wwww.w.
.w..ww..w.
.w.wwww.w.
....ww....
...wwww...
'@
skeletonA = @'
..w....w..
..w....w..
..ww...ww.
'@
skeletonB = @'
...w..w...
...w..w...
...ww.ww..
'@
bunny = @'
.......ww.ww..
.......wq.wq..
.......wq.wq..
.......wq.wq..
......wwwwww..
......wwwwkww.
......wwwwwwwp
......wqwwwww.
..wwwwwwwwww..
.wwwwwwwwwww..
wwwwwwwwwwww..
WWwwwwwwwwww..
.wwwWwwwwww...
.wwwww..www...
'@
egg = @'
...ppp...
..ppppp..
.ppppppp.
.wwwwwww.
pwpwpwpwp
wpwpwpwpw
yyyyyyyyy
ppppppppp
pwwpwwpwp
.ppppppp.
..PPPPP..
'@
chick = @'
...yyyy..
..yyyyyy.
..yyyykyo
..yyyyyoo
yy.yyyyy.
yyyyyyyy.
.yyYYyyy.
..yyyyyy.
...yyyy..
'@
chickA = @'
...o..o..
'@
chickB = @'
....oo...
'@
bellA = @'
.w.......yyy.......w.
www......y.y......www
wwww.....yyy.....wwww
wwwww...yyyyy...wwwww
.wwwww.yyyyyyy.wwwww.
..wwwwwyyyyyyywwwww..
...wwwwyyyyyyywwww...
.......yyyyyyy.......
......yyyyyyyyy......
......YYYYYYYYY......
.....yyyyyyyyyyy.....
.........YYY.........
..........Y..........
'@
bellB = @'
.........yyy.........
.........y.y.........
.........yyy.........
........yyyyy........
...wwwwyyyyyyywwww...
..wwwwwyyyyyyywwwww..
.wwwwwwyyyyyyywwwwww.
wwwww..yyyyyyy..wwwww
www...yyyyyyyyy...www
w.....YYYYYYYYY.....w
.....yyyyyyyyyyy.....
.........YYY.........
..........Y..........
'@
basket = @'
....bbbbbbb....
...b.......b...
..b.........b..
..b.pp.c.yy.b..
..bppppcyyyyb..
.bbpwpwccywybb.
ttttttttttttttt
nttnttnttnttntt
ttnttnttnttnttn
.ttttttttttttt.
.nttnttnttnttn.
.ttttttttttttt.
..nnnnnnnnnnn..
'@
flower = @'
..rr..
.rrrr.
rryyrr
rryyrr
.rrrr.
..rr..
..gg..
g.gg..
gggg.g
..gggg
..gg..
'@
heart = @'
..rrr.rrr..
.rwwrrrrrr.
rrwrrrrrrRr
rrrrrrrrrRr
rrrrrrrrrRr
.rrrrrrrRr.
..rrrrrRr..
...rrrRr...
....rRr....
.....r.....
'@
loveA = @'
.w.....rrr.rrr.....w.
www...rwwrrrrrr...www
wwww.rrwrrrrrrRr.wwww
wwwwwrrrrrrrrrRrwwwww
.wwwwrrrrrrrrrRrwwww.
..wwwwrrrrrrrRrwwww..
...www.rrrrrRr.www...
........rrrRr........
.........rRr.........
..........r..........
'@
loveB = @'
.......rrr.rrr.......
......rwwrrrrrr......
.....rrwrrrrrrRr.....
..wwwrrrrrrrrrRrwww..
.wwwwrrrrrrrrrRrwwww.
wwwwwwrrrrrrrRrwwwwww
wwww...rrrrrRr...wwww
ww......rrrRr......ww
.........rRr.........
..........r..........
'@
rose = @'
..RRR..
.RrrRR.
.RrRrR.
.RRrRR.
..RRR..
...g...
.g.g...
.ggg.g.
...ggg.
...g...
...g...
...g...
'@
teddy = @'
..nn......nn..
.nttn....nttn.
.nnnnnnnnnnnn.
..nnnnnnnnnn..
..nnknnnnknn..
..nnntttntnn..
..nnntkkttnn..
...nnttttnn...
..nnnnnnnnnn..
.nnnnrrrrnnnn.
nnnnrrrrrrnnnn
nn.nnrrrrnn.nn
...nnnrrnnn...
..nnnnnnnnnn..
.ttnnn..nnntt.
.ttnn....nntt.
'@
cupcake = @'
.....rr.....
.....rr.....
....qqqq....
..qqqqwqqq..
.qqwqqqqqqq.
.qqqqqqwqqq.
qqqqwqqqqqqq
.tntntntntn.
.tntntntntn.
..ntntntnt..
..ntntntnt..
'@
fries = @'
..y.y..y.y.
.yy.y.yy.y.
.yy.yyyy.yy
.yyyyyyyyyy
.yyYyyyYyyy
rryyYyyyYrr
rrrrrrrrrrr
.rrrwwwrrr.
.rrwwwwwrr.
.rrrwwwrrr.
..rrrrrrr..
..rrrrrrr..
..rrrrrrr..
...RRRRR...
'@
waffle = @'
......r.....
....wwwww...
...wwwwwww..
tnttnwwwnttn
nnnnnnnnnnnn
tnttnttnttnt
tnttnttnttnt
nnnnnnnnnnnn
tnttnttnttnt
tnttnttnttnt
nnnnnnnnnnnn
'@
jet = @'
i.................
ii................
iii...............
Iiiiiiiiiccii.....
Iiiiiiiiiiiiiiiiii
IIIIIIIIIIIIIII...
..IIIII...........
..III.............
'@
fish = @'
.......oo......
o....oooooo....
oo..oowwoooo...
oooooowwoookoo.
.ooooowwooooooo
oooooowwooooOo.
oo..oowwoooo...
o....OOOOOO....
.......OO......
'@
whale = @'
......c.c.................
.......c..................
.......c..................
....uuuuuuuuu.........u..u
..uuuuuuuuuuuuu.......uuuu
.uuuuuuuuuuuuuuuu......uu.
uuukuuuuuuuuuuuuuuu...uuu.
uuuuuuuuuuuuuuuuuuuuuuuu..
wwwwuuuuuuuuuuuuuuuuuuu...
.wWwWwWwWwuuuuuuuuuuu.....
..wWwWwWwWwwwuuuuu........
....wwwwwuuww.............
.........uuu..............
'@
crab = @'
.r...........r.
rr.r.......r.rr
rrrr.w...w.rrrr
.rr..k...k..rr.
..r.rrrrrrr.r..
..rrrrrrrrrrr..
...rrrrrrrrr...
...RRRRRRRRR...
'@
crabA = @'
..r.r.r.r.r.r..
.r..r..r.r...r.
'@
crabB = @'
..r.r.r.r.r.r..
..r..r.r..r.r..
'@
weedA = @'
..l....
..ll...
...l..l
.l.l.ll
.ll.ll.
..lll..
...ll..
..ll...
..ll...
...ll..
...ll..
..ll...
'@
weedB = @'
....l..
...ll..
l..l...
ll.l.l.
.ll.ll.
..lll..
..ll...
...ll..
...ll..
..ll...
..ll...
...ll..
'@
chest = @'
..bbbbbbbbbb..
.bnnnnnnnnnnb.
bbbbbbbbbbbbbb
yyyyyyyyyyyyyy
.ywyycyyrywyy.
BBBBBByyBBBBBB
bnnnnnyknnnnnb
bnnnnnyynnnnnb
bnnnnnnnnnnnnb
bbbbbbbbbbbbbb
'@
coral = @'
.p...p....
.p.p.p..p.
.ppp.pp.p.
...p..p.pp
p..pp.ppp.
pp..ppp...
.ppp.p....
...ppp....
....pp....
...pppp...
'@
star = @'
....o....
...ooo...
ooooooooo
.ooooooo.
..ooooo..
..oo.oo..
.oo...oo.
'@
cube = @'
.MMMMMMMMMMM.
MMMMMMMMMMMMS
MMMMMMMMMMMMS
MMkkMMMMkkMMS
MMkkMMMMkkMMS
MMkkMMMMkkMMS
MMMMMMMMMMMMS
MpMMkMMkMMpMS
MppMMkkMMppMS
MMMMMMMMMMMMS
MMMMMMMMMMMMS
MMMMMMMMMMMMS
.SSSSSSSSSSS.
'@
hatSanta = @'
......RRRR...
....RRRRRRR..
...RRRRRRRRR.
..RRRRRRRR.RR
..RRRRRRR..ww
wwwwwwwwwwwww
.wwwwwwwwwww.
'@
hatWitch = @'
.......VV....
.....VVVV....
.....VVV.....
....VVVVV....
....VVVVV....
...oooyyoo...
VVVVVVVVVVVVV
'@
hatBunny = @'
..ww.....ww..
.wqww...wwqw.
.wqqw...wqqw.
.wqqw...wqqw.
.wqqw...wqqw.
..wqw...wqw..
'@
hatParty = @'
......1......
.....yyy.....
.....ccc.....
....ccccc....
....ppppp....
...ppppppp...
...yyyyyyy...
'@
hatLove = @'
.rr.rr.......
.rrrrr..r.r..
..rrr..rrrrr.
...r....rrr..
...i.....r...
....i....i...
....i...i....
'@
hatBelgium = @'
...KKyyyrr...
...KKyyyrr...
...KKyyyrr...
...KKyyyrr...
...KKyyyrr...
.KKKKyyyrrrr.
'@
hatFish = @'
.c....cccc...
.cc.cccccccc.
..cccccccckcc
.cc.cccccccc.
.c....CCCC...
'@
bulb = @'
.d.
111
111
.1.
'@
pennant = @'
ooooooo
ooooooo
.ooooo.
.ooooo.
..ooo..
...o...
'@
smallheart = @'
.rr.rr.
rrrrrrr
rrrrrrr
.rrrrr.
..rrr..
...r...
'@
smallegg = @'
..pp..
.pppp.
wwwwww
pppppp
yyyyyy
.pppp.
'@
wave = @'
cccccccccccccccccccccccccccccccccccc
cccccccccccccccccccccccccccccccccccc
CCcccccCCCCCcccccccCCCCCcccccccCCCCC
.CCCCCCC...CCCCCCCCC...CCCCCCCCC....
'@
flake = @'
..w..
w.w.w
.www.
w.w.w
..w..
'@
dot = 'w'
bigdot = "ww`nww"
leaf = "..oo`n.ooo`nooO.`nO..."
petal = ".qq`nqqq`nqq."
confetti = "r`nr"
ribbon = "yy."
tinyheart = ".r.r.`nrrrrr`n.rrr.`n..r.."
bubble = ".cc.`nc..c`nc..c`n.cc."
tinybubble = "cc`ncc"
}

function Set-Swap([string]$art, [string]$swap) {
    $rows = $art.Replace("`r", '')
    # Two passes, so that r>c c>r also works
    $i = 0; foreach ($s in ($swap -split ' ' | Where-Object { $_ })) { $rows = $rows.Replace($s[0], [char](0xE000 + $i)); $i++ }
    $i = 0; foreach ($s in ($swap -split ' ' | Where-Object { $_ })) { $rows = $rows.Replace([char](0xE000 + $i), $s[2]); $i++ }
    $rows
}
# Letters -> one path per color
function Get-Sprite([string]$art, [double]$x = 0, [double]$y = 0, [double]$c = 3, [string]$swap = '', [switch]$Flip) {
    $rows = (Set-Swap $art $swap) -split "`n"
    $wide = ($rows | Measure-Object Length -Maximum).Maximum
    $paths = New-Object 'Collections.Generic.Dictionary[string,string]'
    for ($r = 0; $r -lt $rows.Count; $r++) {
        foreach ($m in [regex]::Matches($rows[$r], '([^.])\1*')) {
            $n = $m.Length * $c; $k = $m.Value.Substring(0, 1)
            $at = if ($Flip) { $wide - $m.Index - $m.Length } else { $m.Index }
            $d = "M$($x + $at * $c) $($y + $r * $c)h${n}v${c}h-${n}z"
            if ($paths.ContainsKey($k)) { $paths[$k] += $d } else { $paths[$k] = $d }
        }
    }
    -join $(foreach ($k in $paths.Keys) { if ($k -match '[1-4]') { "<path class=`"k$k`" d=`"$($paths[$k])`"/>" } else { "<path fill=`"$($palette[$k])`" d=`"$($paths[$k])`"/>" } })
}
function Get-Rows([string]$name) { @($pics[$name] -split "`n").Count }
# A drawing that stands on the line $base
function Get-Standing([string]$name, $x, $base, $c = 3, $swap = '') { Get-Sprite $pics[$name] $x ($base - (Get-Rows $name) * $c) $c $swap }
# Two drawings that take turns
function Get-Turns([string]$one, [string]$two) { "<g class=`"fa`">$one</g><g class=`"fb`">$two</g>" }

# Things that cross the ground; drawn twice, one width apart, so the picture repeats without a seam
function Get-Walker($w) {
    $c = if ($w.c) { $w.c } else { 3 }
    $legs = if ($w.legs) { Get-Rows "$($w.legs)A" } else { 0 }
    $inner = Get-Standing $w.pic 0 (-$legs * $c) $c $w.swap
    if ($legs) { $inner = "<g class=`"bob`">$inner</g>" + (Get-Turns (Get-Standing "$($w.legs)A" 0 0 $c) (Get-Standing "$($w.legs)B" 0 0 $c)) }
    if ($w.more) { $inner += $w.more }
    if ($w.hop) { $inner = "<g class=`"hop`">$inner</g>" }
    $both = foreach ($x in $w.x, ($w.x - 840)) { "<g transform=`"translate($x $($w.base))`">$inner</g>" }
    "<g class=`"walk`" style=`"animation-duration:$($w.t)s`">$both</g>"
}

function Get-Ground($g) {
    $rise = [int]$g.down
    $body = ''; $edge = ''; $from = 0; $before = $null
    for ($i = 0; $i -le 140; $i++) {
        $a = 2 * [math]::PI * $i / 140
        $y = if ($i -eq 140) { -1 } else { $rise + 192 + 3 * [math]::Round([math]::Sin(2 * $a + 1) * 1.4 + [math]::Sin(5 * $a) * 0.9) }
        if ($null -ne $before -and $y -ne $before) {
            $w = ($i - $from) * 6
            $body += "M$($from * 6) ${before}h${w}V${tall}h-${w}z"; $edge += "M$($from * 6) ${before}h${w}v6h-${w}z"
            $from = $i
        }
        $before = $y
    }
    $random = New-Object Random 7
    $dots = ''
    for ($i = 0; $i -lt 70; $i++) { $w = 3 * $random.Next(1, 5); $dots += "M$($random.Next(0, 275) * 3) $($rise + 210 + $random.Next(0, [int](($tall - 213 - $rise) / 3)) * 3)h${w}v3h-${w}z" }
    "<path fill=`"$($g.body)`" d=`"$body`"/><path fill=`"$($g.edge)`" d=`"$edge`"/><path fill=`"$($g.dots)`" d=`"$dots`"/>"
}
# New Year: roofs instead of a field
function Get-City {
    $random = New-Object Random 11
    foreach ($row in @('#26334f', 192, 4), @('#34466b', 222, 12)) {
        $d = ''; $lit = '', '', '', ''; $x = 0
        while ($x -lt 840) {
            $w = [math]::Min(840 - $x, 6 * $random.Next(6, 13)); $y = $row[1] + 3 * $random.Next(0, $row[2])
            $d += "M$x ${y}h${w}V${tall}h-${w}z"
            if ($random.Next(3) -eq 0) { $d += "M$($x + 9) $($y - 12)h3v12h-3z" }
            for ($b = $y + 9; $b -lt $tall - 9; $b += 12) { for ($a = $x + 6; $a -le $x + $w - 12; $a += 12) { $q = $random.Next(9); if ($q -lt 4) { $lit[$q] += "M$a ${b}h6v6h-6z" } } }
            $x += $w
        }
        "<path fill=`"$($row[0])`" d=`"$d`"/><path fill=`"khaki`" d=`"$($lit[0])$($lit[1])`"/><path fill=`"orange`" d=`"$($lit[2])`"/><path class=`"k2`" d=`"$($lit[3])`"/>"
    }
}

# Rope with things that hang from it
function Get-Garland([string]$name, $swaps, $gap = 21, $c = 3) {
    if ($name -eq 'wave') { return (Get-Sprite $pics.wave 0 0 6) + (Get-Sprite $pics.wave 216 0 6) + (Get-Sprite $pics.wave 432 0 6) + (Get-Sprite $pics.wave 648 0 6) }
    $wide = (($pics[$name] -replace "`r") -split "`n" | Measure-Object Length -Maximum).Maximum * $c
    $rope = ''; $hang = ''; $n = 0
    for ($x = 0; $x -lt 840; $x += 3) { $u = ($x % 210) / 105 - 1; $y = 3 * [math]::Round(5 * (1 - $u * $u)); $rope += "M$x ${y}h3v3h-3z" }
    for ($x = $gap / 2; $x -lt 840; $x += $gap) {
        $m = 3 * [math]::Floor($x / 3)
        $u = ($m % 210) / 105 - 1; $y = 3 * [math]::Round(5 * (1 - $u * $u)) + 3
        $hang += -join (Get-Sprite $pics[$name] ($m - 3 * [math]::Floor($wide / 6)) $y $c $swaps[$n % $swaps.Count]); $n++
    }
    "<path fill=`"dimgray`" d=`"$rope`"/>$hang"
}

# Small things that fall (or rise): one picture that repeats in both directions
function Get-Drift($list, $seed) {
    $random = New-Object Random $seed
    foreach ($s in $list) {
        for ($i = 0; $i -lt $s[1]; $i++) {
            $swap = if ($s[3]) { @($s[3])[$i % @($s[3]).Count] } else { '' }
            Get-Sprite $pics[$s[0]] ($random.Next(0, 272) * 3) ($random.Next(0, 90) * 3) $s[2] $swap
        }
    }
}
function Get-Stars($n, $seed) {
    $random = New-Object Random $seed; $d = '', '', ''
    for ($i = 0; $i -lt $n; $i++) { $d[$i % 3] += "M$($random.Next(0, 280) * 3) $($random.Next(8, 62) * 3)h3v3h-3z" }
    foreach ($i in 0..2) { "<path class=`"tw`" style=`"animation-delay:-${i}s`" d=`"$($d[$i])`"/>" }
}
# Fireworks: a spark goes up, then five rings of pixels open one after the other
function Get-Firework($x, $y, $one, $two, $delay, $rays = 14) {
    $r = "<g transform=`"translate($x $y)`" style=`"--d:-${delay}s`"><path class=`"up`" fill=`"white`" d=`"M-1.5 0h3v9h-3z`"/>"
    foreach ($ring in 0..5) {
        $d = ''
        for ($i = 0; $i -lt $rays; $i++) {
            $a = 2 * [math]::PI * ($i + ($ring % 2) * 0) / $rays; $far = 6 + $ring * 9 - $(if ($i % 2) { $ring * 3 } else { 0 })
            $d += "M$(3 * [math]::Round([math]::Cos($a) * $far / 3)) $(3 * [math]::Round([math]::Sin($a) * $far / 3) + $(if ($ring -gt 3) { 3 * ($ring - 3) } else { 0 }))h3v3h-3z"
        }
        $r += "<path class=`"f$ring`" fill=`"$(if ($ring % 2) { $two } else { $one })`" d=`"$d`"/>"
    }
    "$r</g>"
}
function Get-Moon($x, $y) {
    $rows = for ($b = -9; $b -le 9; $b++) { -join (-9..9 | ForEach-Object {
        if ($_ * $_ + $b * $b -gt 84) { '.' } elseif ((($_ + 4) * ($_ + 4) + ($b + 3) * ($b + 3)) -lt 5 -or (($_ - 3) * ($_ - 3) + ($b - 4) * ($b - 4)) -lt 7 -or (($_ - 4) * ($_ - 4) + ($b + 5) * ($b + 5)) -lt 2) { 'E' } else { 'e' } }) }
    Get-Sprite ($rows -join "`n") $x $y 5
}
# The nine-ball building of Brussels, seen from the front
function Get-Atomium {
    $map = @(0..34 | ForEach-Object { , ([char[]]('.' * 29)) })
    $balls = @(14, 4), @(4, 10), @(24, 10), @(14, 17), @(4, 24), @(24, 24), @(14, 30)
    foreach ($e in @(0, 1), @(0, 2), @(1, 4), @(2, 5), @(4, 6), @(5, 6), @(3, 0), @(3, 1), @(3, 2), @(3, 4), @(3, 5), @(3, 6)) {
        $p, $q = $balls[$e[0]], $balls[$e[1]]
        foreach ($s in 0..40) { $map[[int]($p[1] + ($q[1] - $p[1]) * $s / 40)][[int]($p[0] + ($q[0] - $p[0]) * $s / 40)] = 'I' }
    }
    foreach ($b in $balls) { foreach ($y in -4..4) { foreach ($x in -4..4) { if ($x * $x + $y * $y -le 10) { $map[$b[1] + $y][$b[0] + $x] = $(if ($x -le -1 -and $y -le -1 -and $x * $x + $y * $y -le 5) { 'w' } elseif ($x + $y -gt 2) { 'I' } else { 'i' }) } } } }
    ($map | ForEach-Object { -join $_ }) -join "`n"
}
$pics.atomium = Get-Atomium
function Get-Cube($x, $base, $swap, $delay) { "<g class=`"hop`" style=`"animation-delay:-${delay}s`">$(Get-Standing 'cube' $x $base 2 $swap)</g>" }

$partyCss = @'

.k1{animation:k1 1.8s step-end infinite}@keyframes k1{0%{fill:tomato}66%{fill:#6b2418}}
.k2{animation:k2 1.8s -.6s step-end infinite}@keyframes k2{0%{fill:gold}66%{fill:#6b5a00}}
.k3{animation:k3 1.8s -1.2s step-end infinite}@keyframes k3{0%{fill:deepskyblue}66%{fill:#0a4a63}}
.k1{fill:tomato}.k2{fill:gold}.k3{fill:deepskyblue}
.k4{fill:gold;animation:k4 1.4s step-end infinite}@keyframes k4{0%{fill:gold}30%{fill:#ffef9e}45%{fill:gold}70%{fill:khaki}80%{fill:#ffef9e}}
.tw{fill:#d0d0d0;animation:tw 3s step-end infinite}@keyframes tw{0%{fill:#d0d0d0}66%{fill:#555}}
.fa{animation:fa .5s step-end infinite}@keyframes fa{0%{opacity:1}50%{opacity:0}}
.fb{opacity:0;animation:fb .5s step-end infinite}@keyframes fb{0%{opacity:0}50%{opacity:1}}
.bob{animation:bob .5s step-end infinite}@keyframes bob{0%{transform:translateY(0)}50%{transform:translateY(3px)}}
.float{animation:float 3s ease-in-out infinite alternate}@keyframes float{0%{transform:translateY(-5px)}100%{transform:translateY(6px)}}
.hop{animation:hop .7s infinite}@keyframes hop{0%,100%{transform:translateY(0);animation-timing-function:cubic-bezier(.33,.67,.67,1)}50%{transform:translateY(-14px);animation-timing-function:cubic-bezier(.33,0,.67,.33)}}
.walk{animation:walk 40s linear infinite}@keyframes walk{to{transform:translateX(840px)}}
.up{opacity:0;animation:up 5s var(--d) linear infinite}@keyframes up{0%{opacity:1;transform:translateY(130px)}16%{opacity:1;transform:translateY(0)}16.1%,100%{opacity:0}}
'@
foreach ($i in 0..5) { $partyCss += "`n.f$i{opacity:0;animation:f$i 5s var(--d) step-end infinite}@keyframes f$i{0%{opacity:0}$(16 + $i * 4)%{opacity:1}$(28 + $i * 5)%{opacity:0}}" }

$pastel = 'p>p P>P y>y', 'p>c P>C y>w', 'p>y P>Y y>p', 'p>m P>g y>y', 'p>v P>V y>q'
$bright = 'o>r', 'o>y', 'o>c', 'o>l', 'o>v'
$confetti = 'r>r', 'r>y', 'r>c', 'r>l', 'r>p'
$flag = 'M>D S>K k>w', 'M>y S>Y', 'M>r S>R p>y'
$sparks = @('gold', 'orange'), @('deepskyblue', 'white'), @('hotpink', 'gold'), @('limegreen', 'khaki'), @('tomato', 'gold')

$parties = @(
    @{
        name = 'christmas'; hat = 'hatSanta'; drip = 'white', '#b9cede'
        tones = @('crimson', '#ff8a7a', '#8f1029'), @('forestgreen', '#8fdc8f', '#125212'), @('gold', '#ffef9e', '#c99700')
        ground = Get-Ground @{ body = '#a3bccf'; edge = 'white'; dots = '#c4d7e4' }
        top = Get-Garland 'bulb' ('1>1', '1>2', '1>3') 21
        back = Get-Stars 60 3
        stand = @(
            (Get-Standing 'house' 566 262), (Get-Standing 'tree' 6 268 4), (Get-Standing 'tree' 170 252), (Get-Standing 'tree' 500 256), (Get-Standing 'tree' 768 270 4),
            (Get-Standing 'tree' 650 254), (Get-Standing 'present' 62 276), (Get-Standing 'present' 98 280 2 'r>c R>C'), (Get-Standing 'present' 730 278 3 'r>l R>g y>r'), (Get-Standing 'present' 706 281 2 'r>v R>V'),
            (Get-Standing 'snowman' 250 268), (Get-Standing 'cane' 336 262), (Get-Standing 'cane' 438 262))
        walk = @(@{ pic = 'penguin'; legs = 'penguin'; x = 380; base = 286; t = 46 }, @{ pic = 'penguin'; legs = 'penguin'; x = 340; base = 284; t = 46; c = 2 }, @{ pic = 'penguin'; legs = 'penguin'; x = 316; base = 284; t = 46; c = 2 })
        far = @(, @('dot', 90, 3, @('w>W'))); near = @(@('bigdot', 26, 3), @('flake', 7, 3))
        fly = @{ w = 216; h = 60; draw = (-join (Get-Sprite 'dddddddddddddddddddddddddddddddddddd' 70 33)) + "<g class=`"bob`">$(Get-Sprite $pics.sleigh 0 4)</g>" +
            (Get-Turns ((Get-Sprite $pics.deerA 104 12) + (Get-Sprite $pics.deerA 162 6)) ((Get-Sprite $pics.deerB 104 12) + (Get-Sprite $pics.deerB 162 6))) }
    }
    @{
        name = 'newyear'; hat = 'hatParty'; drip = $null
        tones = @('gold', '#fff3b0', '#c99700'), @('silver', 'white', 'gray'), @('deepskyblue', '#a5e6ff', '#0086b8')
        ground = Get-City
        top = Get-Garland 'pennant' $bright 30
        back = (-join (Get-Stars 40 5)) + (Get-Firework 110 58 'gold' 'orange' 0.4) + (Get-Firework 270 70 'deepskyblue' 'white' 2.1) + (Get-Firework 430 52 'hotpink' 'gold' 3.7 16) + (Get-Firework 590 68 'limegreen' 'khaki' 1.2) + (Get-Firework 740 56 'tomato' 'gold' 2.9 16)
        stand = @(0..13 | ForEach-Object { Get-Cube (14 + $_ * 60 + ($_ * 37) % 17) 288 ('M>o S>O', 'M>c S>C', 'M>p S>P p>r', 'M>l S>g', 'M>v S>V', 'M>y S>Y', 'M>r S>R p>y')[$_ % 7] ((($_ * 29) % 70) / 100) })
        walk = @()
        far = @(, @('confetti', 60, 3, $confetti)); near = @(@('confetti', 18, 6, $confetti), @('ribbon', 16, 6, @('y>y', 'y>p', 'y>c')))
    }
    @{
        name = 'valentine'; hat = 'hatLove'; drip = 'lightpink', 'white'
        tones = @('hotpink', '#ffc4de', '#c2386f'), @('crimson', '#ff8a7a', '#8f1029'), @('mediumorchid', '#e6b8f0', 'rebeccapurple')
        ground = Get-Ground @{ body = '#7d2f4f'; edge = 'hotpink'; dots = '#a34a6e' }
        top = Get-Garland 'smallheart' ('r>r', 'r>p', 'r>w', 'r>R') 30
        back = Get-Stars 40 8
        stand = @((Get-Standing 'teddy' 60 268 4), (Get-Standing 'cupcake' 196 262 4), (Get-Standing 'heart' 300 258 4), (Get-Standing 'cupcake' 610 264 4 'q>w w>p'), (Get-Standing 'teddy' 730 270 4 'n>t t>w')) +
            @(8, 34, 142, 168, 268, 372, 398, 500, 526, 552, 684, 708, 800 | ForEach-Object { Get-Standing 'rose' $_ (252 + $_ % 14) 3 $(if ($_ % 3) { '' } else { 'R>p r>q' }) })
        walk = @(, @{ pic = 'cube'; swap = 'M>o S>O p>r'; x = 420; base = 288; t = 44; hop = 1; more = (-join (Get-Standing 'cube' 54 0 3 'M>p S>P p>r')) + (-join (Get-Sprite $pics.tinyheart 39 -54)) })
        far = @(, @('tinyheart', 26, 2, @('r>P', 'r>R'))); near = @(@('tinyheart', 10, 4, @('r>r', 'r>p')), @('smallheart', 6, 3, @('r>q', 'r>r')))
        fly = @{ w = 175; h = 50; draw = (Get-Turns ((Get-Sprite $pics.loveA 0 12) + (Get-Sprite $pics.loveA 112 6 3 'r>p R>P')) ((Get-Sprite $pics.loveB 0 12) + (Get-Sprite $pics.loveB 112 6 3 'r>p R>P'))) }
    }
    @{
        name = 'easter'; hat = 'hatBunny'; drip = 'saddlebrown', 'peru'
        tones = @('hotpink', '#ffc4de', '#c2386f'), @('khaki', '#fffbd1', 'darkkhaki'), @('mediumaquamarine', '#c8f5e2', '#3f8f74')
        ground = Get-Ground @{ body = '#2f7d32'; edge = 'limegreen'; dots = '#4ba34e' }
        top = Get-Garland 'smallegg' $pastel 30
        back = ''
        stand = @((Get-Standing 'basket' 40 270 4), (Get-Standing 'basket' 700 272 4)) +
            @(@(130, 0), @(212, 1), @(352, 2), @(452, 3), @(560, 4), @(646, 0), @(786, 1) | ForEach-Object { Get-Standing 'egg' $_[0] (258 + $_[0] % 13) 3 $pastel[$_[1]] }) +
            @(8, 112, 178, 254, 300, 398, 508, 604, 678, 818 | ForEach-Object { Get-Standing 'flower' $_ (244 + $_ % 17) 3 ('r>r', 'r>p', 'r>w', 'r>v', 'r>c y>w')[$_ % 5] })
        walk = @(@{ pic = 'bunny'; x = 260; base = 288; t = 26; hop = 1 }, @{ pic = 'chick'; legs = 'chick'; x = 560; base = 286; t = 50 }, @{ pic = 'chick'; legs = 'chick'; x = 532; base = 286; t = 50; c = 2 }, @{ pic = 'chick'; legs = 'chick'; x = 508; base = 286; t = 50; c = 2 })
        far = @(, @('petal', 34, 2, @('q>P', 'q>q'))); near = @(, @('petal', 18, 4, @('q>q', 'q>w')))
        fly = @{ w = 210; h = 62; draw = (Get-Turns ((Get-Sprite $pics.bellA 0 18) + (Get-Sprite $pics.bellA 74 4) + (Get-Sprite $pics.bellA 146 18)) ((Get-Sprite $pics.bellB 0 18) + (Get-Sprite $pics.bellB 74 4) + (Get-Sprite $pics.bellB 146 18))) }
    }
    @{
        name = 'april'; hat = 'hatFish'; drip = $null; flip = 232
        tones = @('orange', '#ffd591', '#c76a00'), @('deepskyblue', '#a5e6ff', '#0086b8'), @('hotpink', '#ffc4de', '#c2386f')
        ground = Get-Ground @{ body = '#b08d57'; edge = 'burlywood'; dots = '#8f6f40'; down = 36 }
        top = Get-Garland 'wave'
        back = ''
        stand = @(@(14, 3), @(48, 4), @(178, 3), @(350, 3), @(486, 4), @(596, 3), @(778, 4), @(806, 3) | ForEach-Object { Get-Turns (Get-Standing 'weedA' $_[0] (262 + $_[0] % 9) $_[1]) (Get-Standing 'weedB' $_[0] (262 + $_[0] % 9) $_[1]) }) +
            @((Get-Standing 'chest' 96 278 4), (Get-Standing 'coral' 236 268 4), (Get-Standing 'coral' 660 270 4 'p>v'), (Get-Standing 'star' 400 276 3), (Get-Standing 'star' 736 280 3 'o>r'))
        walk = @(@{ pic = 'crab'; legs = 'crab'; x = 520; base = 288; t = 38 }, @{ pic = 'fish'; x = 200; base = 216; t = 24; c = 2; swap = 'o>c O>C' }, @{ pic = 'fish'; x = 620; base = 196; t = 31; c = 2; swap = 'o>p O>P' })
        far = @(, @('tinybubble', 50, 2, @('c>C'))); near = @(@('bubble', 12, 3), @('tinybubble', 16, 3))
        fly = @{ w = 210; h = 48; draw = "<g class=`"float`">$(Get-Sprite $pics.whale 132 4 3 '' -Flip)$(Get-Sprite $pics.fish 66 14)$(Get-Sprite $pics.fish 8 6 3 'o>y O>Y')</g>" }
    }
    @{
        name = 'belgium'; hat = 'hatBelgium'; drip = $null
        tones = @('#4a4a4a', 'silver', 'black'), @('gold', '#ffef9e', '#c99700'), @('tomato', '#ffab99', 'crimson')
        ground = Get-Ground @{ body = '#2f7d32'; edge = 'limegreen'; dots = '#4ba34e' }
        top = Get-Garland 'pennant' ('o>D', 'o>y', 'o>r') 30
        back = (-join (Get-Stars 40 5)) + (Get-Firework 130 62 'gold' 'white' 0.4 16) + (Get-Firework 330 56 'tomato' 'gold' 2.3) + (Get-Firework 530 66 'gold' 'tomato' 3.6) + (Get-Firework 720 58 'tomato' 'white' 1.3 16)
        stand = @((Get-Standing 'atomium' 30 272 2), (Get-Standing 'fries' 130 268 4), (Get-Standing 'waffle' 236 262 4), (Get-Standing 'fries' 590 266 4), (Get-Standing 'waffle' 680 266 4), (Get-Standing 'atomium' 760 272 2)) +
            @(0..8 | ForEach-Object { Get-Cube (304 + $_ * 30) (268 + ($_ * 7) % 12) $flag[$_ % 3] ((($_ * 29) % 70) / 100) })
        walk = @()
        far = @(, @('confetti', 50, 3, @('r>r', 'r>y', 'r>d'))); near = @(, @('confetti', 24, 6, @('r>y', 'r>r', 'r>D')))
        fly = @{ w = 330; h = 60; draw = (-join (Get-Sprite $pics.jet 270 18)) + (-join (Get-Sprite $pics.jet 214 2)) + (-join (Get-Sprite $pics.jet 214 35)) +
            '<path fill="black" stroke="#555" d="M0 11h210v5H0z"/><path fill="gold" d="M40 28h226v6H40z"/><path fill="tomato" d="M0 45h210v6H0z"/>' }
    }
    @{
        name = 'halloween'; hat = 'hatWitch'; drip = 'limegreen', 'yellowgreen'
        tones = @('orange', '#ffd591', '#c76a00'), @('mediumorchid', '#e6b8f0', 'rebeccapurple'), @('tomato', '#ffab99', '#c23a22')
        ground = Get-Ground @{ body = '#33234a'; edge = 'rebeccapurple'; dots = '#4a3569' }
        top = Get-Garland 'pennant' ('o>o', 'o>v', 'o>l') 30
        back = (-join (Get-Stars 40 9)) + (-join (Get-Moon 690 20)) + (-join (@(130, 40), @(226, 60), @(566, 34) | ForEach-Object { "<g class=`"float`" style=`"animation-delay:-$($_[0] % 7 / 2)s`"><g transform=`"translate($($_[0]) $($_[1]))`">$(Get-Turns (Get-Sprite $pics.batA) (Get-Sprite $pics.batB))</g></g>" }))
        stand = @((Get-Standing 'manor' 20 262 4), (Get-Standing 'deadtree' 776 262 4), (Get-Standing 'deadtree' 300 250 3), (Get-Standing 'tomb' 126 254), (Get-Standing 'tomb' 392 256), (Get-Standing 'tomb' 436 264), (Get-Standing 'tomb' 700 258),
            (Get-Standing 'pumpkin' 176 270 4), (Get-Standing 'pumpkin' 560 268 4), (Get-Standing 'pumpkin' 634 274), (Get-Standing 'pumpkin' 350 276 2), (Get-Standing 'pumpkin' 736 280),
            "<g class=`"float`" opacity=`".9`">$(Get-Standing 'ghost' 490 256 3)</g>", "<g class=`"float`" opacity=`".9`" style=`"animation-delay:-2s`">$(Get-Standing 'ghost' 256 262 3)</g>")
        walk = @(, @{ pic = 'skeleton'; legs = 'skeleton'; x = 420; base = 287; t = 48 })
        far = @(, @('leaf', 26, 2, @('o>b O>B'))); near = @(, @('leaf', 14, 3, @('', 'o>r O>R', 'o>Y O>b')))
        fly = @{ w = 78; h = 62; draw = "<g class=`"float`">$(Get-Sprite $pics.witch 0 3)</g>" }
    }
)

# Snow, icing or slime on the top edges of a letter
function Get-Drip($glyph, $l, $party, $x0, $y0, $c) {
    if (-not $party.drip) { return '' }
    $random = New-Object Random (100 + $l)
    $cap = ''; $lit = ''; $n = 2
    for ($x = 0; $x -lt 14; $x++) {
        $n = [math]::Max(1, [math]::Min(5, $n + $random.Next(-2, 3))); $first = $true
        for ($y = 0; $y -lt 20; $y++) {
            if ($glyph[$y][$x] -ne '#' -or ($y -and $glyph[$y - 1][$x] -eq '#')) { continue }
            $h = 0; $most = if ($first) { $n } else { 1 + $n % 2 }
            while ($h -lt $most -and $y + $h -lt 19 -and $glyph[$y + $h][$x] -eq '#') { $h++ }
            $cap += "M$($x0 + $x * $c) $($y0 + $y * $c)h${c}v$($h * $c)h-${c}z"
            if ($first) { $lit += "M$($x0 + $x * $c) $($y0 + $y * $c)h${c}v${c}h-${c}z" }
            $first = $false
        }
    }
    "<path fill=`"$($party.drip[0])`" d=`"$cap`"/><path fill=`"$($party.drip[1])`" d=`"$lit`"/>"
}

function Save-Party($name, $w, $h, $css, $body, $box) {
    $svg = "<svg xmlns=`"http://www.w3.org/2000/svg`" width=`"$w`" height=`"$h`" viewBox=`"$(if ($box) { $box } else { "0 0 $w $h" })`" shape-rendering=`"crispEdges`">`n$(if ($css) { "<style>$css`n@media (prefers-reduced-motion:reduce){*{animation:none!important}}</style>" })$body</svg>`n"
    [IO.File]::WriteAllText((Join-Path $partyOut $name), $svg.Replace("`r`n", "`n"), (New-Object Text.UTF8Encoding $false))
}
# The scenery of the wall page
function Save-Scenery($party) {
    $n = $party.name
    Save-Party "$n-back.svg" 840 $tall $partyCss (-join $party.back)
    Save-Party "$n-far.svg" 840 $tall '' (-join (Get-Drift $party.far 21))
    Save-Party "$n-near.svg" 840 $tall '' (-join (Get-Drift $party.near 22))
    Save-Party "$n-top.svg" 840 45 $partyCss (-join $party.top)
    Save-Party "$n-ground.svg" 840 ($tall - $strip) $partyCss ((-join $party.ground) + (-join $party.stand) + (-join ($party.walk | ForEach-Object { Get-Walker $_ }))) "0 $strip 840 $($tall - $strip)"
    if ($party.fly) { Save-Party "$n-fly.svg" $party.fly.w $party.fly.h $partyCss (-join $party.fly.draw) }
}
# The banner: scenery behind and in front of the usual show
function Get-PartyBanner($party, $css, $show) {
    $up = if ($party.name -in 'valentine', 'april') { '-' } else { '' }
    $css += $partyCss + "`n.far{animation:drift 26s linear infinite}.near{animation:drift 13s linear infinite}@keyframes drift{to{transform:translateY(${up}${tall}px)}}`n.r,.sr{animation:none}"
    $drift = foreach ($k in 'far', 'near') {
        $one = -join (Get-Drift $party[$k] $(if ($k -eq 'far') { 21 } else { 22 }))
        "<g class=`"$k`"><g id=`"$k`">$one</g><use href=`"#$k`" y=`"$(if ($up) { $tall } else { -$tall })`"/></g>"
    }
    $fly = ''
    if ($party.fly) {
        $css += "`n.cross{transform:translateX(-400px);animation:cross 30s linear infinite}@keyframes cross{0%,4%{transform:translateX(-$($party.fly.w + 10)px)}42%,100%{transform:translateX(850px)}}"
        $fly = "<g class=`"cross`"><g transform=`"translate(0 $(if ($party.flip) { 146 } else { 24 }))`">$(-join $party.fly.draw)</g></g>"
    }
    if ($party.flip) { $show = "<g transform=`"translate(0 $($party.flip)) scale(1 -1)`">$show</g>" }
    $body = "<clipPath id=`"box`"><rect width=`"840`" height=`"$tall`" rx=`"4`"/></clipPath><rect width=`"840`" height=`"$tall`" rx=`"4`" fill=`"$bg`"/>`n<g clip-path=`"url(#box)`"><g class=`"t`">$(-join $party.back)$($drift[0])$fly</g>`n$show`n<g class=`"t`">$(-join $party.ground)$(-join $party.stand)$(-join ($party.walk | ForEach-Object { Get-Walker $_ }))$($drift[1])$(-join $party.top)</g></g><rect x=`".5`" y=`".5`" width=`"839`" height=`"$($tall - 1)`" rx=`"4`" fill=`"none`" stroke=`"#333`"/>"
    $css, $body
}
