# Cards drawn from 7x7 pixel art. Loaded by build.ps1, which defines the helpers and colors.

# One path per color; each letter of the art maps to a color
function Get-Art($rows, $colors, [double]$x = 24, [double]$y = 28, [double]$cell = 9) {
    $r = ''
    foreach ($key in $colors.Keys) {
        $mask = $rows | ForEach-Object { -join ($_.ToCharArray() | ForEach-Object { if ([string]$_ -ceq $key) { '#' } else { '.' } }) }
        $r += "`n<path fill=`"$($colors[$key])`" d=`"$(Get-PixelPath $mask $x $y $cell)`"/>"
    }
    $r
}

function Save-Card($file, $title, $line1, $line2, $css, $art) {
    Save-Svg $file 400 120 "${title}: $line1 $line2" $css ((Get-CardBody $title $line1 $line2) + $art)
}

# Two eyes that look around and blink
$css = @'
.look{animation:look 6s step-end infinite}.lid{animation:lid 6s step-end infinite}
@keyframes look{0%{transform:translateX(0)}20%{transform:translateX(-9px)}42%{transform:translateX(9px)}64%{transform:translateX(0)}}
@keyframes lid{0%{opacity:1}38%{opacity:0}41%{opacity:1}80%{opacity:0}82%{opacity:1}85%{opacity:0}88%{opacity:1}}
'@
$art = '<g class="lid">' + (Get-Art @('.......', '.......', 'www.www', 'www.www', 'www.www') @{ w = $ink }) +
    "`n<path class=`"look`" fill=`"tomato`" d=`"M33 55h9v9h-9zM69 55h9v9h-9z`"/></g>"
Save-Card 'follows.svg' 'SHE FOLLOWS YOU' 'A horror map for Gorilla Tag,' 'still in the works' $css $art

# Conveyor belt
$css = '.belt{animation:belt 1.6s linear infinite}@keyframes belt{to{transform:translateX(36px)}}'
$items = ''; $ticks = ''
foreach ($i in -1..2) {
    $items += "M$(24 + $i * 36) 46h18v18h-18z"
    $ticks += "M$(24 + $i * 36) 73h18v9h-18z"
}
$art = "`n<clipPath id=`"k`"><path d=`"M24 28h63v63h-63z`"/></clipPath><path fill=`"$off`" d=`"M24 64h63v27h-63z`"/>" +
    "<g clip-path=`"url(#k)`"><g class=`"belt`"><path fill=`"orange`" d=`"$items`"/><path fill=`"$bg`" d=`"$ticks`"/></g></g>"
Save-Card 'utils.svg' "Cassian42's Utils" 'Zoom, free camera and infinite' 'conveyors for Satisfactory' $css $art

# Fast forward
$css = '.f{fill:limegreen;animation:f 1.2s step-end infinite}.g{animation-delay:-.8s}@keyframes f{0%{fill:limegreen}50%{fill:#3d3d3d}}'
$chevron = '#..', '##.', '###', '##.', '#..'
$art = "`n<path class=`"f`" d=`"$(Get-PixelPath $chevron 24 37 9)`"/><path class=`"f g`" d=`"$(Get-PixelPath $chevron 60 37 9)`"/>"
Save-Card 'launcher.svg' 'Fast Launcher' 'Plays the newest Geometry Dash' 'levels one after another' $css $art

# Too many channels, then only the useful ones
$css = ".u{fill:$off;animation:u 5s step-end infinite}.v{fill:mediumseagreen;animation:v 5s step-end infinite}@keyframes u{0%{fill:tomato}40%{fill:$off}}@keyframes v{0%{fill:tomato}40%{fill:mediumseagreen}}"
$keep = '1,1', '4,0', '5,3', '2,4', '0,5', '6,6'
$u = ''; $v = ''
foreach ($r in 0..6) { foreach ($c in 0..6) {
    $d = "M$(25 + $c * 9) $(29 + $r * 9)h7v7h-7z"
    if ($keep -contains "$c,$r") { $v += $d } else { $u += $d }
} }
Save-Card 'ports.svg' 'NoTooManyPort' 'Stops big Minecraft modpacks from' 'being kicked for too many channels' $css "`n<path class=`"u`" d=`"$u`"/><path class=`"v`" d=`"$v`"/>"

# Calculator with a chase on its screen
$css = '.h{animation:h 1.6s steps(4,jump-none) infinite alternate}@keyframes h{from{transform:translateX(0)}to{transform:translateX(21px)}}'
$art = (Get-Art @('#######', '#sssss#', '#sssss#', '#sssss#', '#######', '#k#k#k#', '#######', '#k#k#k#', '#######') @{ '#' = '#8c8c8c'; s = '#242424'; k = $bg } 31 28 7) +
    "`n<g class=`"h`"><path fill=`"gold`" d=`"M38 42h7v7h-7z`"/><path fill=`"deepskyblue`" d=`"M45 42h7v7h-7z`"/></g>"
Save-Card 'casio.svg' 'Cache-Cache 3D' '3D hide and seek on a Casio' 'calculator, for two over a cable' $css $art

# Sword with a glint running up the blade
$css = '.s{animation:s 2.4s step-end infinite}@keyframes s{0%{transform:translate(0,0)}8%{transform:translate(9px,-9px)}16%{transform:translate(18px,-18px)}24%{transform:translate(27px,-27px)}32%{transform:translate(27px,-27px);opacity:0}}'
$art = (Get-Art @('.....bb', '....bbb', '...bbb.', 'g.bbb..', '.gbb...', '.hg....', 'h..g...') @{ b = $ink; g = 'gold'; h = 'peru' }) +
    "`n<path class=`"s`" fill=`"deepskyblue`" d=`"M51 55h9v9h-9z`"/>"
Save-Card 'sword.svg' 'Lame des Brumes' 'A sword adventure in real 3D,' 'made in Scratch' $css $art

# YouTube
$css = '.b{animation:b 3s step-end infinite}@keyframes b{0%{transform:translateY(0)}85%{transform:translateY(3px)}92%{transform:translateY(0)}}'
$body = "<rect x=`".5`" y=`".5`" width=`"839`" height=`"71`" rx=`"4`" fill=`"$bg`" stroke=`"#333`"/><g class=`"b`">" +
    (Get-Art @('.rrrrr.', 'rrrrrrr', 'rrrrrrr', 'rrrrrrr', '.rrrrr.') @{ r = 'red' } 27 16 8) + (Get-Art $chevron @{ '#' = 'white' } 50 26 4) +
    "</g>`n<text x=`"112`" y=`"42`" fill=`"$ink`" font-family=`"$sans`" font-size=`"18`" font-weight=`"600`">YouTube<tspan dx=`"12`" fill=`"#a8a8a8`" font-weight=`"400`">@cassian42</tspan></text>"
Save-Svg 'youtube.svg' 840 72 'YouTube: @cassian42' $css $body
