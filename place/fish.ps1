# Fills the aquarium. One fish for each person who follows Cassian422, starred a project, placed a pixel or asked for a fish.
# (GitHub tells nobody who looks at a profile, so those who only look have no fish.)
#   fish.ps1 -Out folder                    writes aquarium.svg
#   fish.ps1 -Out folder -Names a,b,c       same with made-up people, GitHub is not asked
#   fish.ps1 -Answer                        replies to the open issues named "Fish" and closes them
param([string]$Out, [string[]]$Names, [switch]$Answer)
$ErrorActionPreference = 'Stop'
$owner = 'Cassian422'
$most = 36          # above that, 36 people are drawn at random each time

$common = 'clown', 'angel', 'tang', 'long', 'tetra', 'veil'
$rare = 'puffer', 'turtle', 'jelly', 'angler'
$inks = @(@('tomato', '#c23a22'), @('orange', '#c76a00'), @('gold', '#c99700'), @('limegreen', '#1f8a1f'), @('deepskyblue', '#0086b8'), @('mediumorchid', 'rebeccapurple'),
    @('hotpink', '#c2386f'), @('mediumaquamarine', '#3f8f74'), @('white', 'silver'), @('mediumslateblue', '#4a3fa8'))
$half = @{ clown = 14; angel = 20; tang = 14; long = 11; tetra = 8; veil = 14; puffer = 17; turtle = 12; jelly = 18; angler = 18; shark = 17; diver = 20 }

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
    $repos = gh api "users/$owner/repos?type=owner" --paginate --jq '.[]|select(.stargazers_count>0 and (.fork|not))|.name'
    if ($LASTEXITCODE -ne 0) { throw 'Could not read the projects' }
    # The robot's key only opens this repository. The stars of the others are public, so they are read without a key
    try {
        foreach ($r in $repos) {
            for ($page = 1; $page -le 5; $page++) {
                $list = @(Invoke-RestMethod "https://api.github.com/repos/$owner/$r/stargazers?per_page=100&page=$page" -TimeoutSec 15 | ForEach-Object { $_ })
                $found += $list | Where-Object { $_.type -eq 'User' } | ForEach-Object { $_.login }
                if ($list.Count -lt 100) { break }
            }
        }
    }
    catch {
        # Too many questions from the same address: keep the people who are already in the water
        Write-Host "Stars not read: $($_.Exception.Message)"
        $before = [string](Invoke-WebRequest "https://raw.githubusercontent.com/$owner/$owner/banner/aquarium.svg" -UseBasicParsing -SkipHttpErrorCheck).Content
        $found += [regex]::Matches($before, '<text y="\d+">([A-Za-z0-9-]+)</text>') | ForEach-Object { $_.Groups[1].Value }
    }
    # Pixels and fish are both asked for with an issue
    $asked = gh api "repos/$owner/$owner/issues?state=all&per_page=100" --paginate --jq '.[]|select(.pull_request|not)|[.user.type,.user.login,.title]|@tsv'
    if ($LASTEXITCODE -ne 0) { throw 'Could not read the issues' }
    foreach ($line in $asked) { $type, $name, $title = $line -split "`t", 3; if ($type -eq 'User' -and $title -match '^(Pixel|Fish)') { $found += $name } }
    $found | Where-Object { $_ -match '^[A-Za-z0-9-]{1,39}$' } | Sort-Object -Unique
}

if ($Answer) {
    $called = @{ clown = 'clownfish'; angel = 'angelfish'; tang = 'surgeonfish'; long = 'barracuda'; tetra = 'tetra'; veil = 'goldfish'; puffer = 'pufferfish'; turtle = 'turtle'; jelly = 'jellyfish'; angler = 'anglerfish'; shark = 'golden shark'; diver = 'diver' }
    $luck = @{ common = ''; rare = ' **Rare: 1 out of 5.**'; legendary = ' **LEGENDARY: 1 out of 42!**'; owner = '' }
    $open = gh issue list --state open --limit 200 --json number,author,title
    if ($LASTEXITCODE -ne 0) { throw 'Could not list the issues' }
    foreach ($issue in ($open -join "`n") | ConvertFrom-Json | ForEach-Object { $_ }) {
        if ([string]$issue.title -notlike 'Fish*') { continue }
        $k = Get-Kind ([string]$issue.author.login)
        gh issue close ([int]$issue.number) --comment "You are in the aquarium: $($called[$k.shape]).$($luck[$k.rank]) It shows up within 5 minutes: https://github.com/$owner"
    }
    return
}

$people = @(if ($Names) { $Names } else { Get-People })
if ($people.Count -gt $most) { $people = @($owner) + @($people | Where-Object { $_ -ne $owner } | Get-Random -Count ($most - 1)) }

$inv = [Globalization.CultureInfo]::InvariantCulture
$lanes = [math]::Max(1, $people.Count); $i = 0
# Spread over the height, in an order that depends on the names
$school = foreach ($name in $people | Sort-Object { (Get-Kind $_).bytes[7] }, { $_ }) {
    $k = Get-Kind $name; $b = $k.bytes; $tall = [int]($half[$k.shape] * $k.size)
    $y = [int](48 + $tall / 2 + (($i * 7) % $lanes + 0.5) / $lanes * (232 - 48 - $tall)); $i++
    $edge = [math]::Max(46, $name.Length * 4)
    $from = $edge + $b[8]; $to = 840 - $edge - $b[9]
    $time = 22 + $b[10] % 26; $late = [math]::Round($b[11] / 255 * $time, 1).ToString($inv)
    $scale = $k.size.ToString($inv)
    "<g transform=`"translate(0 $y)`" style=`"--a:${from}px;--b:${to}px;--t:${time}s;--d:-${late}s;--m:$($k.main);--s:$($k.shade);--l:$($k.second)`"><g class=`"go`"><g class=`"bob`"><g class=`"turn t`"><use href=`"#$($k.shape)`" transform=`"scale($scale)`"/></g>$(if ($k.rank -eq 'legendary') { '<use href="#shine"/>' })<text y=`"$($tall + 13)`">$name</text></g></g></g>"
}
$file = Get-ChildItem (Join-Path (Split-Path $PSScriptRoot) 'assets') -Filter 'aquarium.*.svg' | Select-Object -First 1
$svg = [IO.File]::ReadAllText($file.FullName)
if (-not $svg.Contains('<!--fish-->')) { throw 'No place for the fish' }
New-Item -ItemType Directory -Force $Out | Out-Null
[IO.File]::WriteAllText((Join-Path (Resolve-Path $Out).Path 'aquarium.svg'), $svg.Replace('<!--fish-->', $school -join "`n"), (New-Object Text.UTF8Encoding $false))
"$($people.Count) in the aquarium"
