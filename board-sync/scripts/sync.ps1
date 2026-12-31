param(
  [Parameter(Mandatory)][int]$ProjectNumber,
  [string]$Owner = "@me",
  [string]$Repo,              # e.g. wendreof/WealthTrack — required to add missing issues
  [string]$ProjectId,        # optional PVT_... ; discovered if omitted
  [string]$StatusFieldId,    # optional PVTSSF_... ; discovered if omitted
  [switch]$Apply
)

$ErrorActionPreference = "Stop"

# Optional env overrides (BOARD_OPT_DONE, BOARD_OPT_RESEARCH, BOARD_OPT_PLAN,
# BOARD_OPT_READY, BOARD_OPT_INPROGRESS, BOARD_OPT_REVIEW); discovered otherwise.
$optDone = $env:BOARD_OPT_DONE
$optResearch = $env:BOARD_OPT_RESEARCH
$optPlan = $env:BOARD_OPT_PLAN
$optReady = $env:BOARD_OPT_READY
$optInProgress = $env:BOARD_OPT_INPROGRESS
$optReview = $env:BOARD_OPT_REVIEW

function Get-LabelStatus([string[]]$labels) {
  foreach ($l in $labels) {
    switch -Regex ($l) {
      '^status:ready$' { return 'Ready' }
      '^status:plan$'  { return 'Plan' }
      '^status:research$' { return 'Research' }
      '^status:in_progress$' { return 'In progress' }
      '^status:review$' { return 'Review' }
    }
  }
  return 'Research'
}

# 1. List issues
$issues = if ($Repo) {
  gh issue list --repo $Repo --state all --limit 200 --json number,state,labels | ConvertFrom-Json
} else { @() }

# 2. List project items
$itemsJson = gh project item-list $ProjectNumber --owner $Owner --limit 200 --format json | ConvertFrom-Json
$byNumber = @{}
foreach ($it in $itemsJson.items) { $byNumber[[int]$it.content.number] = $it }

$report = @()
foreach ($iss in $issues) {
  $labels = @($iss.labels | ForEach-Object name)
  $desired = if ($iss.state -eq 'CLOSED') { 'Done' } else { Get-LabelStatus $labels }
  if ($byNumber.ContainsKey([int]$iss.number)) {
    $item = $byNumber[[int]$iss.number]
    $current = $item.status
    if ($current -ne $desired) {
      $report += [pscustomobject]@{ Number=$iss.number; From=$current; To=$desired; Action='set'; Id=$item.id }
    }
  } else {
    if ($iss.state -eq 'OPEN' -and ($labels -match '^status:')) {
      $report += [pscustomobject]@{ Number=$iss.number; From='(absent)'; To=$desired; Action='add'; Id=$null }
    }
  }
}

$report | Format-Table -AutoSize

if (-not $Apply) {
  Write-Host "Dry run. Re-run with -Apply to commit changes."
  return
}

# 3. Discover ids when not passed (see references/wealthtrack.md)
if (-not $ProjectId) {
  $ProjectId = (gh project view $ProjectNumber --owner $Owner --format json | ConvertFrom-Json).id
}
if (-not $StatusFieldId -or -not $optDone) {
  $fields = gh project field-list $ProjectNumber --owner $Owner --format json | ConvertFrom-Json
  $status = $fields.fields | Where-Object { $_.name -eq 'Status' }
  $StatusFieldId = $status.id
  $byName = @{}
  foreach ($o in $status.options) { $byName[$o.name] = $o.id }
  $optDone = $byName['Done']
  $optResearch = $byName['Research']
  $optPlan = $byName['Plan']
  $optReady = $byName['Ready']
  $optInProgress = $byName['In progress']
  $optReview = $byName['Review']
}

foreach ($row in $report) {
  if ($row.Action -eq 'set') {
    $map = @{ 'Done'=$optDone; 'Research'=$optResearch; 'Plan'=$optPlan; 'Ready'=$optReady; 'In progress'=$optInProgress; 'Review'=$optReview }
    $optId = $map[$row.To]
    if (-not $optId) { Write-Warning "No option id for $($row.To)"; continue }
    gh project item-edit --id $row.Id --project-id $ProjectId --field-id $StatusFieldId --single-select-option-id $optId
  } elseif ($row.Action -eq 'add' -and $Repo) {
    $url = "https://github.com/$Repo/issues/$($row.Number)"
    gh project item-add $ProjectNumber --owner $Owner --url $url
    # Caller re-runs to set Status after add returns the new item id.
  }
}
Write-Host "Applied $($report.Count) change(s)."
