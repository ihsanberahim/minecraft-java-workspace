# Setup script for Spigot Minecraft Server
Write-Host "Starting Spigot Server setup..." -ForegroundColor Green

# Create BuildTools directory if it doesn't exist
$buildToolsDir = "BuildTools"
if (-not (Test-Path $buildToolsDir)) {
    New-Item -ItemType Directory -Path $buildToolsDir
}
Set-Location $buildToolsDir

# Download BuildTools.jar
Write-Host "Downloading BuildTools.jar..." -ForegroundColor Yellow
$buildToolsUrl = "https://hub.spigotmc.org/jenkins/job/BuildTools/lastSuccessfulBuild/artifact/target/BuildTools.jar"
Invoke-WebRequest -Uri $buildToolsUrl -OutFile "BuildTools.jar"

# Check if Java is installed
try {
    $javaVersion = java -version 2>&1
    Write-Host "Java is installed" -ForegroundColor Green
} catch {
    Write-Host "Java is not installed. Please install Java 17 or later and run this script again." -ForegroundColor Red
    exit 1
}

# Build Spigot
Write-Host "Building Spigot (this may take several minutes)..." -ForegroundColor Yellow
java -jar BuildTools.jar --rev latest

# Move the built spigot.jar to the server directory
Write-Host "Moving spigot.jar to server directory..." -ForegroundColor Yellow
Move-Item -Path "spigot-*.jar" -Destination "../spigot.jar" -Force

# Create server startup script
Set-Location ..
$startScript = @"
@echo off
java -Xms2G -Xmx2G -jar spigot.jar nogui
pause
"@
Set-Content -Path "start-server.bat" -Value $startScript

Write-Host "Setup complete!" -ForegroundColor Green
Write-Host "To start your server:" -ForegroundColor Cyan
Write-Host "1. Run start-server.bat" -ForegroundColor Cyan
Write-Host "2. Accept the EULA by editing eula.txt" -ForegroundColor Cyan
Write-Host "3. Run start-server.bat again to start the server" -ForegroundColor Cyan
