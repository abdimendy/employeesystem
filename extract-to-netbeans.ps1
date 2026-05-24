# Hal riix: dhammaan files-ka bundle-ka ka soo saar NetBeans project
param(
    [string]$BundleFile = "$PSScriptRoot\NETBEANS_FULL_BUNDLE.txt",
    [string]$NetBeansProject = "$env:USERPROFILE\Documents\NetBeansProjects\EmployeeManagementSystem"
)

if (-not (Test-Path $BundleFile)) {
    Write-Host "ERROR: NETBEANS_FULL_BUNDLE.txt lama helin." -ForegroundColor Red
    exit 1
}

$text = Get-Content $BundleFile -Raw -Encoding UTF8
$matches = [regex]::Matches($text, '(?ms)^===== FILE: (.+?) =====\r?\n(.+?)\r?\n===== END FILE =====')

if ($matches.Count -eq 0) {
    Write-Host "ERROR: Bundle format invalid." -ForegroundColor Red
    exit 1
}

$webRoot = Join-Path $NetBeansProject "web"
$javaRoot = Join-Path $NetBeansProject "src\java"
$libRoot = Join-Path $NetBeansProject "lib"
New-Item -ItemType Directory -Force -Path $webRoot, $javaRoot, $libRoot | Out-Null

$count = 0
foreach ($m in $matches) {
    $rel = $m.Groups[1].Value.Trim() -replace '/', '\'
    $content = $m.Groups[2].Value

    if ($rel -like 'src\main\webapp\*') {
        $target = Join-Path $webRoot ($rel -replace '^src\\main\\webapp\\', '')
    } elseif ($rel -like 'src\main\java\*') {
        $target = Join-Path $javaRoot ($rel -replace '^src\\main\\java\\', '')
    } elseif ($rel -like 'src\main\resources\*') {
        $target = Join-Path $webRoot "WEB-INF\classes\" ($rel -replace '^src\\main\\resources\\', '')
    } elseif ($rel -like 'database\*') {
        $target = Join-Path $NetBeansProject $rel
    } else {
        continue
    }

    $dir = Split-Path $target -Parent
    if ($dir) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
    [System.IO.File]::WriteAllText($target, $content, [System.Text.UTF8Encoding]::new($false))
    $count++
}

# MySQL JAR
$jarUrl = "https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/8.3.0/mysql-connector-j-8.3.0.jar"
$jarPath = Join-Path $libRoot "mysql-connector-j-8.3.0.jar"
if (-not (Test-Path $jarPath)) {
    Write-Host "Downloading MySQL driver..."
    Invoke-WebRequest -Uri $jarUrl -OutFile $jarPath -UseBasicParsing
}

Write-Host ""
Write-Host "Done! $count files created at:" -ForegroundColor Green
Write-Host $NetBeansProject
Write-Host ""
Write-Host "NetBeans tallaabooyin:" -ForegroundColor Cyan
Write-Host "1. File -> New Project -> Java Web -> Web Application"
Write-Host "2. Magac: EmployeeManagementSystem (haddii aan jirin)"
Write-Host "3. Right-click project -> Properties -> Libraries -> Add JAR -> lib\mysql-connector-j-8.3.0.jar"
Write-Host "4. Copy web\ iyo src\java\ content into project (haddii project cusub yahay, isticmaal folder-kan)"
Write-Host "   AMA: File -> Open Project -> dooro folder-ka Desktop\New folder\EmployeeManagementSystem"
Write-Host "5. phpMyAdmin: import database\employee_db.sql"
Write-Host "6. Run project (Tomcat)"
