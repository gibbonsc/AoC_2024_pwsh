<# Day 2 part 1 #>

Function Test-Transitions {
    [CmdletBinding()]
    param([int[]] $Sequence)
    $DeltaPrev = $Sequence[1] - $Sequence[0]
    if ($DeltaPrev -eq 0 -or $DeltaPrev -gt 3 -or $DeltaPrev -lt -3) {
        return $false
    }
    for ($i = 2; $i -lt $Sequence.Length; $i++) {
        $DeltaNext = $Sequence[$i] - $Sequence[$i-1]
        if ($DeltaPrev * $DeltaNext -le 0) { return $false }
        if ($DeltaNext -gt 3 -or $DeltaNext -lt -3) { return $false }
    }
    return $true
}

#$Inp = Get-Content .\02example.txt
$Inp = Get-Content .\02input.txt

$Reports = @()
$Inp | ForEach-Object { $Reports += , @($_ -split ' ') }

$Acc = 0
foreach ($r in $Reports) {
    $Acc += (Test-Transitions $r) ? 1 : 0
}
Write-Output $Acc
