# DOST313 - Assignment 7, Variant 5
# FIFO / LRU page replacement simulator (PowerShell 5.1+)
param(
    [ValidateSet('FIFO','LRU','All')][string]$Algo = 'All',
    [ValidateRange(1,1000)][int]$Frames = 3,
    [string]$Ref = '1,3,0,3,5,6,3,1,0,5,6,4,3,1,6'
)

function Invoke-PageReplacement {
    param([int[]]$Pages, [int]$Capacity, [string]$Algorithm)
    $memory = [System.Collections.Generic.List[int]]::new()
    $fifo = [System.Collections.Generic.Queue[int]]::new()
    $lastUsed = @{}
    $faults = 0
    $hits = 0
    Write-Host "`nAlgorithm: $Algorithm"
    Write-Host ('-' * 48)
    for ($i = 0; $i -lt $Pages.Count; $i++) {
        $page = $Pages[$i]
        if ($memory.Contains($page)) {
            $hits++
            $result = 'HIT'
        } else {
            $faults++
            $result = 'FAULT'
            if ($memory.Count -ge $Capacity) {
                if ($Algorithm -eq 'FIFO') {
                    $victim = $fifo.Dequeue()
                } else {
                    $victim = $memory[0]
                    foreach ($candidate in $memory) {
                        if ($lastUsed[$candidate] -lt $lastUsed[$victim]) { $victim = $candidate }
                    }
                }
                [void]$memory.Remove($victim)
            }
            $memory.Add($page)
            if ($Algorithm -eq 'FIFO') { $fifo.Enqueue($page) }
        }
        $lastUsed[$page] = $i
        $state = $memory -join ', '
        Write-Host ("Page: {0} | Frames: [{1}] | {2}" -f $page,$state,$result)
    }
    Write-Host ('-' * 48)
    Write-Host "Total Page Faults: $faults"
    Write-Host "Total Hits: $hits"
    return [pscustomobject]@{ Algorithm=$Algorithm; Faults=$faults; Hits=$hits }
}

try {
    $pages = @($Ref.Split(',') | ForEach-Object {
        $part = $_.Trim()
        $number = 0
        if (-not [int]::TryParse($part, [ref]$number) -or $number -lt 0) {
            throw "Invalid page number: '$part'"
        }
        $number
    })
    if ($pages.Count -eq 0) { throw 'Reference string is empty.' }
    $algorithms = if ($Algo -eq 'All') { @('FIFO','LRU') } else { @($Algo) }
    $results = foreach ($a in $algorithms) { Invoke-PageReplacement -Pages $pages -Capacity $Frames -Algorithm $a }
    Write-Host "`nCOMPARISON"
    $results | Format-Table -AutoSize
} catch {
    Write-Error $_.Exception.Message
    exit 1
}
