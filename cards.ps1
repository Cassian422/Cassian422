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

# Monkey that blinks
$css = '.e{animation:e 4s step-end infinite}@keyframes e{0%{opacity:1}60%{opacity:0}64%{opacity:1}70%{opacity:0}74%{opacity:1}}'
$art = (Get-Art @('.#####.', '.#####.', 'f#f#f#f', 'f#fff#f', '.#fff#.', '.fkkkf.', '..fff..') @{ '#' = 'saddlebrown'; f = 'burlywood'; k = $bg }) +
    "`n<path class=`"e`" fill=`"$bg`" d=`"M42 55h9v9h-9zM60 55h9v9h-9z`"/>"
Save-Card 'monkey.svg' 'My old Gorilla Tag mods' 'The mods I used to play with' '' $css $art
