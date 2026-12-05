<# Day 3 part 1 #>

$Inp = Get-Content .\03example.txt
#$Inp = Get-Content .\03input.txt

[string[]]$MulOps = [regex]::Matches($Inp, '(?<mul>mul\(\d+,\d+\))').Value

$Acc = 0
foreach ($op in $MulOps) {
    $Pairs = $op.Trim('m','u','l','(',')')
    $Nums = [int[]]($Pairs -split ',')
    $Product = $Nums[0] * $Nums[1]
    $Acc += $Product
}
Write-Output $Acc
