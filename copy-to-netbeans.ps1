# Hal riix: toos ugu copy garee NetBeans project (bundle la'aan)
param(
    [string]$Source = "$PSScriptRoot",
    [string]$Dest = "$env:USERPROFILE\Documents\NetBeansProjects\EmployeeManagementSystem"
)

$webSrc = Join-Path $Source "src\main\webapp"
$javaSrc = Join-Path $Source "src\main\java"
$resSrc = Join-Path $Source "src\main\resources"
$dbSrc = Join-Path $Source "database"

$webDest = Join-Path $Dest "web"
$javaDest = Join-Path $Dest "src\java"
$libDest = Join-Path $Dest "lib"

New-Item -ItemType Directory -Force -Path $webDest, $javaDest, $libDest, (Join-Path $Dest "database") | Out-Null

robocopy $webSrc $webDest /E /NFL /NDL /NJH /NJS /nc /ns /np | Out-Null
robocopy $javaSrc $javaDest /E /NFL /NDL /NJH /NJS /nc /ns /np | Out-Null
robocopy $dbSrc (Join-Path $Dest "database") /E /NFL /NDL /NJH /NJS /nc /ns /np | Out-Null
New-Item -Force -Path (Join-Path $webDest "WEB-INF\classes") | Out-Null
Copy-Item (Join-Path $resSrc "db.properties") (Join-Path $webDest "WEB-INF\classes\") -Force

$jar = Join-Path $libDest "mysql-connector-j-8.3.0.jar"
if (-not (Test-Path $jar)) {
    Invoke-WebRequest -Uri "https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.3.0/mysql-connector-j-8.3.0.jar" -OutFile $jar -UseBasicParsing
}

Write-Host "Copied to: $Dest" -ForegroundColor Green
Write-Host "NetBeans: File -> Open Project -> $Source (habka ugu fudud)"
