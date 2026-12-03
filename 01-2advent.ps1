<# Day 1 part 2 #>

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
$GroupedRightHash = $RightList | Group-Object -AsHashTable #-Property Name -Value Count
# $GroupedRightHash
$TotalSimilarity = 0
$LeftList | ForEach-Object {
    $Score = $_ * $GroupedRightHash[$_].Count
    $TotalSimilarity += $Score
    # Write-Output ($_, $GroupedRightHash[$_].Count, $Score, $TotalSimilarity -join ',')
}
Write-Output $TotalSimilarity
