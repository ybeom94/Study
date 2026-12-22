param(
    [string]$currentFile
)

$currentPath = Split-Path -Parent $currentFile

$ErrorActionPreference = "Stop"

# Java / Maven / Tomcat 경로
$env:JAVA_HOME = "C:\jdk-21.0.2"
$env:MAVEN_HOME = "C:\apache-maven-3.10.3"
$env:CATALINA_HOME = "C:\Users\sist\Desktop\apache-tomcat-11.0.29\apache-tomcat-11.0.29"
$env:CATALINA_BASE = $env:CATALINA_HOME

# PATH 환경변수 추가
$env:Path = "$env:JAVA_HOME\bin;$env:MAVEN_HOME\bin;$env:Path"

# Maven 프로젝트 탐색
$project = Get-Item -LiteralPath $currentPath

while ($null -ne $project)
{
    if (Test-Path (Join-Path $project.FullName "pom.xml"))
    {
        break
    }

    $project = $project.Parent
}

if ($null -eq $project)
{
    Write-Host "Maven project not found."
    exit 1
}

Set-Location $project.FullName

Write-Host "Project: $($project.FullName)"

# Maven 빌드
mvn clean package

if ($LASTEXITCODE -ne 0)
{
    Write-Host "Build failed."
    exit 1
}

# WAR 파일 탐색
$war = @(Get-ChildItem -Path "target" -Filter "*.war" -File)

if ($war.Count -ne 1)
{
    Write-Host "Expected exactly one WAR file."
    exit 1
}

# Context Path 설정
$context = $war[0].BaseName

# Tomcat 배포
Copy-Item $war[0].FullName `
    "$env:CATALINA_HOME\webapps\$($war[0].Name)" -Force

# Tomcat 실행 확인
$running = Test-NetConnection localhost `
    -Port 8080 `
    -InformationLevel Quiet `
    -WarningAction SilentlyContinue

if (-not $running)
{
    & "$env:CATALINA_HOME\bin\startup.bat"
}

# 브라우저 실행
Start-Sleep -Seconds 5

$webRoot = Join-Path $project.FullName "src\main\webapp"
$url = "http://localhost:8080/"

if ($context -ne "ROOT")
{
    $url += "$context/"
}

if ($currentFile.StartsWith("$webRoot\", [System.StringComparison]::OrdinalIgnoreCase))
{
    $relativePath = $currentFile.Substring($webRoot.Length + 1)
    $relativePath = $relativePath.Replace("\", "/")

    $url += $relativePath
}

Start-Process $url