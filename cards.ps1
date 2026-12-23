# Cards drawn from 7x7 pixel art. Loaded by build.ps1, which defines the helpers and colors.

# One path per color; each letter of the art maps to a color
function Get-Art($rows, $colors, [double]$x = 24, [double]$y = 28, [double]$cell = 9) {
    $r = ''
    foreach ($key in $colors.Keys) {
        $mask = @($rows | ForEach-Object { -join ($_.ToCharArray() | ForEach-Object { if ([string]$_ -ceq $key) { '#' } else { '.' } }) })
        $r += "`n<path fill=`"$($colors[$key])`" d=`"$(Get-PixelPath $mask $x $y $cell)`"/>"
    }
    $r
}

function Save-Card($file, $title, $line1, $line2, $css, $art) {
    Save-Svg $file 400 120 "${title}: $line1 $line2" $css ((Get-CardBody $title $line1 $line2) + $art)
}

# Old monkey: he blinks and his beard grows row by row, then he shaves
$css = 'path{shape-rendering:crispEdges}.e{animation:e 4s step-end infinite}@keyframes e{0%{opacity:1}60%{opacity:0}64%{opacity:1}70%{opacity:0}74%{opacity:1}}'
$head = '...#######...', '..#########..', '..#fff#fff#..', 'ff#fffffff#ff', 'ff#fffffff#ff', '..#fffffff#..', '..fffkfkfff..', '..fffffffff..', '..ffkkkkkff..', '...fffffff...'
$art = (Get-Art $head @{ '#' = 'saddlebrown'; f = 'burlywood'; k = $bg } 23 15 5) +
    "`n<path class=`"e`" fill=`"$bg`" d=`"M43 35h5v5h-5zM63 35h5v5h-5z`"/>"
$beard = '..b.......b..', '..bs.....sb..', '...bbsbbbs...', '...sbbbsbb...', '...bbsbbbb...', '....bbbsb....', '....sbbbb....', '....bbsb.....', '.....bbb.....', '.....sb......', '......b......'
for ($n = 0; $n -lt $beard.Count; $n++) {
    $css += "`n.h$n{animation:h$n 8s step-end infinite}@keyframes h$n{0%{opacity:0}$(8 + $n * 5)%{opacity:1}94%{opacity:0}}"
    $art += "<g class=`"h$n`">$(Get-Art @($beard[$n]) @{ b = 'gainsboro'; s = 'darkgray' } 23 (50 + $n * 5) 5)</g>"
}
Save-Card 'monkey.svg' 'My-Old-Gorilla-tag-s-MOD' 'The mods I used to play with' '' $css $art
