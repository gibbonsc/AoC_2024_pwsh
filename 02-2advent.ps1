<# Day 2 part 2 #>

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
    $Size = $r.Count
    if (Test-Transitions $r) { $Acc++ }
    else {
        $Dampened = , @($r[1..($Size - 1)])
        for ($i = 1; $i -lt $Size - 1; $i++ ) {
            $Dampened += , ($r[0..($i - 1)] + $r[($i + 1)..($Size - 1)])
        }
        $Dampened += , @($r[0..($Size - 2)])
        foreach ($d in $Dampened) {
            if (Test-Transitions $d) { $Acc++; break }
        }
    }
}
Write-Output $Acc
