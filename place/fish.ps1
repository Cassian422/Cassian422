# Fills the aquarium. One fish for each person who follows Cassian422, starred this repository, placed a pixel or asked for a fish.
# (GitHub tells nobody who looks at a profile, so those who only look have no fish.)
#   fish.ps1 -Out folder                    writes aquarium.svg
#   fish.ps1 -Out folder -Names a,b=Bob     same with made-up people, GitHub is not asked
#   fish.ps1 -Answer                        replies to the open issues named "Fish" and closes them
param([string]$Out, [string[]]$Names, [switch]$Answer)
$ErrorActionPreference = 'Stop'
$owner = 'Cassian422'
$most = 36          # above that, 36 people are drawn at random each day

$common = 'clown', 'angel', 'tang', 'long', 'tetra', 'veil'
$rare = 'puffer', 'turtle', 'jelly', 'angler'
$inks = @(@('tomato', '#c23a22'), @('orange', '#c76a00'), @('gold', '#c99700'), @('limegreen', '#1f8a1f'), @('deepskyblue', '#0086b8'), @('mediumorchid', 'rebeccapurple'),
    @('hotpink', '#c2386f'), @('mediumaquamarine', '#3f8f74'), @('white', 'silver'), @('mediumslateblue', '#4a3fa8'))
$half = @{ clown = 14; angel = 20; tang = 14; long = 11; tetra = 8; veil = 14; puffer = 17; turtle = 12; jelly = 18; angler = 18; shark = 17; diver = 20 }

$called = @{ clown = 'clownfish'; angel = 'angelfish'; tang = 'surgeonfish'; long = 'barracuda'; tetra = 'tetra'; veil = 'goldfish'; puffer = 'pufferfish'; turtle = 'turtle'; jelly = 'jellyfish'; angler = 'anglerfish'; shark = 'golden shark'; diver = 'diver' }

# Drawn from the name: a surprise the first time, then always the same fish
function Get-Kind([string]$name) {
    $b = [Security.Cryptography.SHA256]::Create().ComputeHash([Text.Encoding]::UTF8.GetBytes("fish $($name.ToLowerInvariant())"))
    $luck = ([int]$b[0] * 65536 + [int]$b[1] * 256 + [int]$b[2]) % 4200
    $one = $b[4] % $inks.Count; $two = ($one + 1 + $b[5] % ($inks.Count - 1)) % $inks.Count
    $kind = @{ shape = $common[$b[3] % $common.Count]; main = $inks[$one][0]; shade = $inks[$one][1]; second = $inks[$two][0]; rank = 'common'; bytes = $b; size = @(1, 1, 1.3333)[$b[6] % 3] }
    if ($name -eq $owner) { $kind.shape = 'diver'; $kind.size = 1; $kind.rank = 'owner' }
    elseif ($luck -lt 100) { $kind.shape = 'shark'; $kind.main = 'gold'; $kind.shade = '#c99700'; $kind.second = '#fff3b0'; $kind.rank = 'legendary'; $kind.size = 1.3333 }   # 1 out of 42
    elseif ($luck -lt 940) { $kind.shape = $rare[$b[3] % $rare.Count]; $kind.rank = 'rare' }                                            # 1 out of 5
    $kind
}

function Get-People {
    $found = @($owner)
    $found += gh api "users/$owner/followers" --paginate --jq '.[].login'
    if ($LASTEXITCODE -ne 0) { throw 'Could not read the followers' }
    # Only the stars of this repository: the robot's key does not open the others
    $found += gh api "repos/$owner/$owner/stargazers" --paginate --jq '.[].login'
    if ($LASTEXITCODE -ne 0) { throw 'Could not read the stars' }
    # Pixels and fish are both asked for with an issue
    $asked = gh api "repos/$owner/$owner/issues?state=all&per_page=100" --paginate --jq '.[]|select(.pull_request|not)|[.user.type,.user.login,.title]|@tsv'
    if ($LASTEXITCODE -ne 0) { throw 'Could not read the issues' }
    foreach ($line in $asked) { $type, $name, $title = $line -split "`t", 3; if ($type -eq 'User' -and $title -match '^(Pixel|Fish)') { $found += $name } }
    $found | Where-Object { $_ -match '^[A-Za-z0-9-]{1,39}$' } | Sort-Object -Unique
}

if ($Answer) {
    $luck = @{ common = ''; rare = ' **Rare: 1 out of 5.**'; legendary = ' **LEGENDARY: 1 out of 42!**'; owner = '' }
    $open = gh issue list --state open --limit 200 --json number,author,title
    if ($LASTEXITCODE -ne 0) { throw 'Could not list the issues' }
    foreach ($issue in ($open -join "`n") | ConvertFrom-Json | ForEach-Object { $_ }) {
        if ([string]$issue.title -notlike 'Fish*') { continue }
        $k = Get-Kind ([string]$issue.author.login)
        gh issue close ([int]$issue.number) --comment "You are in the aquarium: $($called[$k.shape]).$($luck[$k.rank]) Look at the profile: https://github.com/$owner"
    }
    return
}

# The name people chose to show. They can write anything there: no odd characters, 20 at most, and never read as code
function Get-Shown([string]$login, [string]$typed) {
    $clean = ([string]$typed -replace '[\p{Cc}\p{Cf}\p{Co}\p{Cn}]', '' -replace '(\p{M}{2})\p{M}+', '$1' -replace '\s+', ' ').Trim()
    if (-not $clean) { return $login }
    $letters = New-Object Globalization.StringInfo $clean
    if ($letters.LengthInTextElements -gt 20) { $clean = $letters.SubstringByTextElements(0, 19).Trim() + [char]0x2026 }
    $clean
}
$shown = @{}
if ($Names) { $Names = foreach ($n in $Names) { $login, $typed = $n -split '=', 2; $shown[$login] = Get-Shown $login $typed; $login } }

$people = @(if ($Names) { $Names } else { Get-People })
if ($people.Count -gt $most) { $people = @($owner) + @($people | Where-Object { $_ -ne $owner } | Get-Random -Count ($most - 1) -SetSeed ([int](Get-Date).ToUniversalTime().ToString('yyyyMMdd'))) }

if (-not $Names) {
    foreach ($login in $people) {
        $typed = (gh api "users/$login" --jq '.name // empty') -join ' '
        $shown[$login] = Get-Shown $login $(if ($LASTEXITCODE -eq 0) { $typed })
    }
}

$inv = [Globalization.CultureInfo]::InvariantCulture
$lanes = [math]::Max(1, $people.Count); $i = 0
# Spread over the height, in an order that depends on the names
$school = foreach ($name in $people | Sort-Object { (Get-Kind $_).bytes[7] }, { $_ }) {
    $k = Get-Kind $name; $b = $k.bytes; $tall = [int]($half[$k.shape] * $k.size)
    $top = $tall + $(if ($k.shape -eq 'diver') { 15 } else { 0 })  # the snorkel sticks out
    $y = [int](48 + $top + (($i * 7) % $lanes + 0.5) / $lanes * (197 - $tall - $top)); $i++
    $label = [Security.SecurityElement]::Escape($shown[$name])
    $edge = [math]::Max(46, $shown[$name].Length * 4)
    $from = $edge + $b[8]; $to = 840 - $edge - $b[9]
    $time = 22 + $b[10] % 26; $late = [math]::Round($b[11] / 255 * $time, 1).ToString($inv)
    $scale = $k.size.ToString($inv)
    $wide = [int](66 * $k.size)
    "<g class=`"who`" data-name=`"$name`" data-shown=`"$label`" data-kind=`"$($called[$k.shape])`" data-rank=`"$($k.rank)`" transform=`"translate(0 $y)`" style=`"--a:${from}px;--b:${to}px;--t:${time}s;--d:-${late}s;--m:$($k.main);--s:$($k.shade);--l:$($k.second)`"><g class=`"go`"><g class=`"bob`"><rect x=`"-$($wide / 2)`" y=`"-$($top + 16)`" width=`"$wide`" height=`"$($tall + $top + 16)`" fill=`"none`" pointer-events=`"all`"/><g class=`"turn t`"><g class=`"grow`"><use href=`"#$($k.shape)`" transform=`"scale($scale)`"/></g></g>$(if ($k.rank -eq 'legendary') { '<use href="#shine"/>' })<text y=`"-$($top + 5)`">$label</text></g></g></g>"
}
# Claude drew all this, so it lives there too: on the sand, in front of the others
$school = @($school) + '<g class="who" data-name="" data-shown="Claude" data-kind="built this aquarium" data-rank="owner" data-url="https://claude.com/claude-code" transform="translate(0 243)" style="--a:70px;--b:770px;--t:58s;--d:-9s"><g class="go"><rect x="-33" y="-34" width="66" height="50" fill="none" pointer-events="all"/><g class="turn t"><g class="grow"><use href="#claude"/></g></g><text y="-20">Claude</text></g></g>'
$file = Get-ChildItem (Join-Path (Split-Path $PSScriptRoot) 'assets') -Filter 'aquarium.*.svg' | Select-Object -First 1
$svg = [IO.File]::ReadAllText($file.FullName)
if (-not $svg.Contains('<!--fish-->')) { throw 'No place for the fish' }
New-Item -ItemType Directory -Force $Out | Out-Null
[IO.File]::WriteAllText((Join-Path (Resolve-Path $Out).Path 'aquarium.svg'), $svg.Replace('<!--fish-->', $school -join "`n"), (New-Object Text.UTF8Encoding $false))
"$($people.Count) in the aquarium"
