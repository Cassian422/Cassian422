# Link buttons, one per network. Loaded by build.ps1 after cards.ps1.

$chevron = '#..', '##.', '###', '##.', '#..'

function Save-Link($file, $name, $handle, $rows, $colors, $extra = '') {
    $body = "<rect x=`".5`" y=`".5`" width=`"275`" height=`"55`" rx=`"4`" fill=`"$bg`" stroke=`"#333`"/>" +
        (Get-Art $rows $colors 14 14 4) + $extra +
        "`n<text font-family=`"$sans`"><tspan x=`"54`" y=`"25`" fill=`"$ink`" font-size=`"15`" font-weight=`"600`">$name</tspan>" +
        "<tspan x=`"54`" y=`"42`" fill=`"#a8a8a8`" font-size=`"13`">$handle</tspan></text>"
    Save-Svg "link-$file.svg" 276 56 "${name}: $handle" '' $body
}

Save-Link 'youtube' 'YouTube' '@cassian42' @('.......', '.#####.', '#######', '#######', '#######', '.#####.', '.......') @{ '#' = 'red' } `
    (Get-Art $chevron @{ '#' = 'white' } 25 23 2)
Save-Link 'x' 'X' '@Cassian42' @('#.....#', '.#...#.', '..#.#..', '...#...', '..#.#..', '.#...#.', '#.....#') @{ '#' = $ink }
Save-Link 'reddit' 'Reddit' 'r/Cassian42' @('....#..', '...#...', '.#####.', '#w###w#', '#######', '##www##', '.#####.') @{ '#' = 'orangered'; w = 'white' }
Save-Link 'steam' 'Steam' 'Cassian42' @('.#####.', '###www#', '###w#w#', '###www#', '#ww####', '#ww####', '.#####.') @{ '#' = 'steelblue'; w = 'white' }
Save-Link 'scratch' 'Scratch' 'cvdb' @('#.....#', '##...##', '#######', '#k###k#', '#######', '##www##', '.#####.') @{ '#' = 'orange'; k = $bg; w = 'white' }
Save-Link 'duolingo' 'Duolingo' 'Cassian422' @('#.....#', '#######', '#wk#kw#', '#ww#ww#', '###o###', '#######', '.#####.') @{ '#' = 'limegreen'; w = 'white'; k = $bg; o = 'orange' }
