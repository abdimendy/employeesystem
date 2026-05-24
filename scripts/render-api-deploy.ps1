# Requires: RENDER_API_KEY, GitHub repo already on Render (Blueprint) OR manual service create
$ErrorActionPreference = "Stop"
$key = $env:RENDER_API_KEY
if (-not $key) { Write-Host "Set RENDER_API_KEY first"; exit 1 }

$headers = @{
    Accept = "application/json"
    Authorization = "Bearer $key"
    "Content-Type" = "application/json"
}

$services = Invoke-RestMethod -Uri "https://api.render.com/v1/services?limit=20" -Headers $headers
$ems = $services | ForEach-Object { $_.service } | Where-Object { $_.name -match "employee" }
if ($ems) {
    $id = $ems[0].id
    Write-Host "Triggering deploy for $($ems[0].name) ($id)..."
    Invoke-RestMethod -Method Post -Uri "https://api.render.com/v1/services/$id/deploys" -Headers $headers -Body '{}' | Out-Null
    Write-Host "Deploy started. URL: $($ems[0].serviceDetails.url)"
} else {
    Write-Host "No EMS service found. Create Blueprint from render.yaml in Render Dashboard first."
    Write-Host "https://dashboard.render.com/blueprints"
}
