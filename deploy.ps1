# Build and deploy Employee Management System to XAMPP Tomcat
$ErrorActionPreference = "Stop"

$ProjectRoot = $PSScriptRoot
$JavaHome    = "C:\Program Files\Java\jdk1.8.0_202"
$TomcatHome  = "C:\xampp\tomcat"
$DeployDir   = Join-Path $TomcatHome "webapps\EmployeeManagementSystem"
$ClassesDir  = Join-Path $DeployDir "WEB-INF\classes"
$LibDir      = Join-Path $DeployDir "WEB-INF\lib"
$SrcJava     = Join-Path $ProjectRoot "src\main\java"
$SrcWeb      = Join-Path $ProjectRoot "src\main\webapp"
$SrcRes      = Join-Path $ProjectRoot "src\main\resources"
$BuildDir    = Join-Path $ProjectRoot "target\classes"

Write-Host "[1/4] Preparing folders..." -ForegroundColor Cyan
New-Item -ItemType Directory -Force -Path $ClassesDir, $LibDir | Out-Null
New-Item -ItemType Directory -Force -Path $BuildDir | Out-Null

$mysqlJar = Get-ChildItem "$LibDir\mysql-connector*.jar" -ErrorAction SilentlyContinue |
    Select-Object -First 1
if (-not $mysqlJar) {
    $mysqlJar = Get-ChildItem "$env:USERPROFILE\.m2\repository\com\mysql\mysql-connector-j\*\mysql-connector-j-*.jar" -ErrorAction SilentlyContinue |
        Sort-Object FullName -Descending | Select-Object -First 1
    if ($mysqlJar) {
        Copy-Item $mysqlJar.FullName $LibDir -Force
        $mysqlJar = Get-ChildItem "$LibDir\mysql-connector*.jar" | Select-Object -First 1
    }
}

if (-not $mysqlJar) {
    throw "MySQL connector JAR not found. Run Maven build once or copy mysql-connector-j.jar to WEB-INF/lib."
}

$cp = @(
    (Join-Path $TomcatHome "lib\servlet-api.jar"),
    (Join-Path $TomcatHome "lib\jsp-api.jar"),
    $mysqlJar.FullName
) -join ";"

Write-Host "[2/4] Compiling Java..." -ForegroundColor Cyan
$env:JAVA_HOME = $JavaHome
$javac = Join-Path $JavaHome "bin\javac.exe"
$javaFiles = Get-ChildItem -Path $SrcJava -Filter "*.java" -Recurse | ForEach-Object { $_.FullName }
if ($javaFiles.Count -eq 0) {
    throw "No Java source files found."
}

& $javac -encoding UTF-8 -source 1.8 -target 1.8 -cp $cp -d $BuildDir @($javaFiles)
if ($LASTEXITCODE -ne 0) {
    throw "Compilation failed."
}

Write-Host "[3/4] Copying web app..." -ForegroundColor Cyan
robocopy $SrcWeb $DeployDir /E /XD WEB-INF /NFL /NDL /NJH /NJS /nc /ns /np | Out-Null
if ($LASTEXITCODE -ge 8) {
    throw "Failed to copy web files (robocopy exit $LASTEXITCODE)."
}

Copy-Item (Join-Path $SrcRes "db.properties") (Join-Path $ClassesDir "db.properties") -Force
robocopy $BuildDir $ClassesDir /E /NFL /NDL /NJH /NJS /nc /ns /np | Out-Null
if ($LASTEXITCODE -ge 8) {
    throw "Failed to copy compiled classes (robocopy exit $LASTEXITCODE)."
}

$webXml = Join-Path $DeployDir "WEB-INF\web.xml"
if (-not (Test-Path $webXml)) {
    Copy-Item (Join-Path $SrcWeb "WEB-INF\web.xml") (Join-Path $DeployDir "WEB-INF\web.xml") -Force
}

Write-Host "[4/4] Deploy complete -> $DeployDir" -ForegroundColor Green
