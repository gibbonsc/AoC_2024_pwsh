<# Day 1 part 1 #>
[CmdletBinding()]

#$Inp = Get-Content .\01example.txt
$Inp = Get-Content .\01input.txt
$LeftList = @()
$RightList = @()
$Inp | ForEach-Object {
    $Id1, $Id2 = $_ -split "\s+"
    # Write-Output "$Id1, $Id2"
    $LeftList += , [int]$Id1
    $RightList += , [int]$Id2
}
$SortedLeftList = $LeftList | Sort-Object
$SortedRightList = $RightList | Sort-Object
# Write-Output ($SortedLeftList -join ',')
# Write-Output ($SortedRightList -join ',')
$TotalDistance = 0
0..($Inp.Count - 1) | ForEach-Object {
    $Delta = $SortedLeftList[$_] - $SortedRightList[$_]
    if ($Delta -lt 0) { $Delta *= -1 }
    $TotalDistance += $Delta
}
Write-Output $TotalDistance
