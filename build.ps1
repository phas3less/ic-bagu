$ErrorActionPreference = "Stop"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

$baseDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$dataDir = Join-Path $baseDir "data"
$templatePath = Join-Path $baseDir "template.html"
$outHtmlPath = Join-Path $baseDir "dv_bagu.html"

$moduleFiles = @(
    "01_sv.json",
    "02_uvm.json",
    "03_digital_verilog.json",
    "04_bus_protocol.json",
    "05_linux_eda.json"
)

$validModules = @("SV", "UVM", "DIGITAL", "BUS", "EDA")
$validPriorities = @("P0", "P1")
$seenIds = @{}
$allQuestions = New-Object System.Collections.ArrayList
$countsByMod = @{}
$p0Count = 0

foreach ($fname in $moduleFiles) {
    $fpath = Join-Path $dataDir $fname
    if (-not (Test-Path $fpath)) {
        throw "Missing data file: $fpath"
    }
    $raw = [System.IO.File]::ReadAllText($fpath, $utf8NoBom)
    $items = $raw | ConvertFrom-Json
    if ($null -eq $items -or $items.Count -eq 0) {
        throw "$fname is empty"
    }
    foreach ($q in $items) {
        if (-not $q.id -or -not $q.module -or -not $q.moduleName -or -not $q.priority -or -not $q.title -or -not $q.summary -or -not $q.points) {
            throw "Invalid schema in $fname (id=$($q.id))"
        }
        if ($seenIds.ContainsKey($q.id)) {
            throw "Duplicate question id: $($q.id)"
        }
        $seenIds[$q.id] = $true
        if ($validModules -notcontains $q.module) {
            throw "Invalid module $($q.module) for $($q.id)"
        }
        if ($validPriorities -notcontains $q.priority) {
            throw "Invalid priority $($q.priority) for $($q.id)"
        }
        if ($q.points.Count -lt 1) {
            throw "Empty points for $($q.id)"
        }
        if ($q.priority -eq "P0") { $p0Count++ }
        if (-not $countsByMod.ContainsKey($q.module)) { $countsByMod[$q.module] = 0 }
        $countsByMod[$q.module]++
        [void]$allQuestions.Add($q)
    }
}

$jsonPayload = ConvertTo-Json -InputObject $allQuestions.ToArray() -Depth 10 -Compress
$jsonPayload = $jsonPayload.Replace("</", "<\/")

$template = [System.IO.File]::ReadAllText($templatePath, $utf8NoBom)
if (-not $template.Contains("__QUESTIONS_JSON__")) {
    throw "Placeholder __QUESTIONS_JSON__ not found in template.html"
}

$finalHtml = $template.Replace("__QUESTIONS_JSON__", $jsonPayload)
[System.IO.File]::WriteAllText($outHtmlPath, $finalHtml, $utf8NoBom)
$indexHtmlPath = Join-Path $baseDir "index.html"
[System.IO.File]::WriteAllText($indexHtmlPath, $finalHtml, $utf8NoBom)

# Sanity check
$written = [System.IO.File]::ReadAllText($outHtmlPath, $utf8NoBom)
if ($written.Contains("__QUESTIONS_JSON__")) {
    throw "Placeholder replacement failed"
}

Write-Output "SUCCESS: Generated $outHtmlPath ($($written.Length) chars)"
Write-Output "Total questions: $($allQuestions.Count) (P0: $p0Count, P1: $($allQuestions.Count - $p0Count))"
foreach ($k in $validModules) {
    Write-Output "  - ${k}: $($countsByMod[$k])"
}
