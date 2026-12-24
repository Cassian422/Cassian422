# Link buttons, one per network, drawn from 14x14 or 28x28 pixel art. Loaded by build.ps1 after cards.ps1.

function Save-Link($file, $name, $handle, $colors, $rows) {
    $body = "<rect x=`".5`" y=`".5`" width=`"275`" height=`"55`" rx=`"4`" fill=`"$bg`" stroke=`"#333`"/>" +
        (Get-Art $rows $colors 14 14 (28 / $rows.Count)) +
        "`n<text font-family=`"$sans`"><tspan x=`"54`" y=`"25`" fill=`"$ink`" font-size=`"15`" font-weight=`"600`">$name</tspan>" +
        "<tspan x=`"54`" y=`"42`" fill=`"#a8a8a8`" font-size=`"13`">$handle</tspan></text>"
    Save-Svg "link-$file.svg" 276 56 "${name}: $handle" $crisp $body
}

Save-Link 'youtube' 'YouTube' '@cassian42' @{ r = 'red'; w = 'white' } @(
    '..............', '..............', '.rrrrrrrrrrrr.', 'rrrrrrrrrrrrrr', 'rrrrrwrrrrrrrr', 'rrrrrwwwrrrrrr', 'rrrrrwwwwwrrrr',
    'rrrrrwwwwwrrrr', 'rrrrrwwwrrrrrr', 'rrrrrwrrrrrrrr', 'rrrrrrrrrrrrrr', '.rrrrrrrrrrrr.', '..............', '..............')
Save-Link 'x' 'X' '@Cassian42' @{ w = $ink } @(
    'wwwww......ww.', 'ww.ww.....ww..', '.ww.ww...ww...', '.ww..ww.ww....', '..ww.wwww.....', '...ww.ww......', '...ww..ww.....',
    '....ww..ww....', '.....ww.ww....', '....wwww.ww...', '...ww.ww..ww..', '..ww...ww.ww..', '.ww.....ww.ww.', 'ww......wwwww.')
Save-Link 'reddit' 'Reddit' 'r/Cassian42' @{ o = 'orangered'; w = 'white' } @(
    '.........oo...', '......ooooo...', '......o..oo...', '......o.......', '...oooooooo...', 'oooooooooooooo', 'oooooooooooooo',
    '.ooowwoowwooo.', '.ooowwoowwooo.', '.oooooooooooo.', '.oowoooooowoo.', '..oowwwwwwoo..', '...oooooooo...', '..............')
Save-Link 'steam' 'Steam' 'Cassian42' @{ b = 'steelblue'; w = 'white' } @(
    '..........bbbbbbbb..........', '........bbbbbbbbbbbb........', '......bbbbbbbbbbbbbbbb......', '.....bbbbbbbbbbbbbbbbbb.....',
    '....bbbbbbbbbbbbbwwwwbbb....', '...bbbbbbbbbbbbwwwwwwwwbb...', '..bbbbbbbbbbbbwwwwwwwwwwbb..', '..bbbbbbbbbbbbwwwbbbbwwwbb..',
    '.bbbbbbbbbbbbwwwbbbbbbwwwbb.', '.bbbbbbbbbbbbwwwbbbbbbwwwbb.', 'bbbbbbbbbbbbbwwwbbbbbbwwwbbb', 'bbbbbbbbbbbbbwwwbbbbbbwwwbbb',
    'bbbbbbbbbbbbbwwwwbbbbwwwbbbb', 'wwbbbbbbbbbbwwwwwwwwwwwwbbbb', 'wwwwbbbbbbbwwwwwwwwwwwwbbbbb', 'wwwwwwbbbbbwwwwwwwwwwbbbbbbb',
    'wwwwwwwwwwwwwwwwwbbbbbbbbbbb', 'wwwwwwwwwwwwwwwwbbbbbbbbbbbb', '.wwwwwwwwbbwwwwbbbbbbbbbbbb.', '.bbwwwwwbbbbwwbbbbbbbbbbbbb.',
    '..bbbwwwbbbbwwbbbbbbbbbbbb..', '..bbbbwwwbbwwwbbbbbbbbbbbb..', '...bbbbwwwwwwbbbbbbbbbbbb...', '....bbbbwwwwbbbbbbbbbbbb....',
    '.....bbbbbbbbbbbbbbbbbb.....', '......bbbbbbbbbbbbbbbb......', '........bbbbbbbbbbbb........', '..........bbbbbbbb..........')
Save-Link 'scratch' 'Scratch' 'cvdb' @{ o = 'orange'; w = 'white'; k = $bg } @(
    '.o..........o.', '.oo........oo.', '.ooo......ooo.', '.oooooooooooo.', '.oooooooooooo.', 'oowwwoooowwwoo', 'oowkwoooowkwoo',
    'oowwwoooowwwoo', 'ooooowkkwooooo', 'oowwwwwwwwwwoo', 'owwkwwwwwwkwwo', '.owwkkkkkkwwo.', '..owwwwwwwwo..', '...oooooooo...')
Save-Link 'duolingo' 'Duolingo' 'Cassian422' @{ g = 'limegreen'; l = 'greenyellow'; w = 'white'; k = $bg; o = 'orange' } @(
    'gg..........gg', 'gggg......gggg', 'gggggggggggggg', 'ggwwwwggwwwwgg', 'gwwwwwwwwwwwwg', 'gwwkkwwwwkkwwg', 'gwwkkwwwwkkwwg',
    'gwwwwwoowwwwwg', 'ggwwwoooowwwgg', 'ggggggoogggggg', 'gggllllllllggg', 'ggllllllllllgg', '.gggggggggggg.', '..oo......oo..')
