<# Day 3 part 2 #>

#$Inp = "xmul(2,4)&mul[3,7]!^don't()_mul(5,5)+mul(32,64](mul(11,8)undo()?mul(8,5))"
$Inp = (Get-Content -Raw .\03input.txt)

# (?s)  -- let . also match newlines in the raw (single line) input
# don't\(\)  -- start disabling matches at don't()
# .*?  -- non-greedy wildcard match
# do\(\)  -- stop disabling matches at do()
# (?:do\(\)|$)  -- stop disabling matches at either do() or end-anchor
$RegExpr = "(?s)don't\(\).*?(?:do\(\)|$)"

# Collect all the "disabled" spans/runs
$REMatches = [regex]::Matches($Inp, $RegExpr)
# These objects contain Length properties
# These objects also contain Index properties pertaining to $Inp

# Find the collection of enabled runs (between the disabled runs)
[string[]]$EnabledRuns = @()
$i = 0  # index where an enabled run starts
foreach ($Run in $REMatches) {
    if ($Run.Index -gt $i) {
        $EnabledRuns += , $Inp.Substring($i, $Run.Index - $i)
    }
    $i = $Run.Index + $Run.Length  # index of next enabled run
}
if ($i -lt $Inp.Length) {
    $EnabledRuns += , $Inp.Substring($i)  # last enabled run
}

$Acc = 0
foreach ($e in $EnabledRuns) {
    [string[]]$MulOps = [regex]::Matches($e, '(?<mul>mul\(\d+,\d+\))').Value
    foreach ($op in $MulOps) {
        $Pairs = $op.Trim('m','u','l','(',')')
        $Nums = [int[]]($Pairs -split ',')
        $Product = $Nums[0] * $Nums[1]
        $Acc += $Product
    }
}
Write-Output $Acc
