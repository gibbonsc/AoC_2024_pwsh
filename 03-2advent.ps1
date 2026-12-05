<# Day 3 part 2 #>

#$Inp = "xmul(2,4)&mul[3,7]!^don't()_mul(5,5)+mul(32,64](mul(11,8)undo()?mul(8,5))"
#$Inp = Get-Content .\03input.txt

#[string[]]$Enabled = [regex]::Matches($Inp), '()'

$text = '98ab76cdef54ghi32jk10'
$re = '\d+'

$ReMatches = [regex]::Matches($text, $re)
$gaps = [System.Collections.Generic.List[string]]::new()
$position = 0

foreach ($match in $reMatches) {
    if ($match.Index -gt $position) {
        $gaps.Add($text.Substring($position, $match.Index - $position))
    }
    $position = $match.Index + $match.Length
}
if ($position -lt $text.Length) {
    $gaps.Add($text.Substring($position))
}

$gaps.ToArray()

# [string[]]$MulOps = [regex]::Matches($Inp, '(?<mul>mul\(\d+,\d+\))').Value

# $Acc = 0
# foreach ($op in $MulOps) {
#     $Pairs = $op.Trim('m','u','l','(',')')
#     $Nums = [int[]]($Pairs -split ',')
#     $Product = $Nums[0] * $Nums[1]
#     $Acc += $Product
# }
# Write-Output $Acc
