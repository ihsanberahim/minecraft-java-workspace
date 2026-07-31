# Minecraft Plugin Manager Script
param(
    [switch]$CheckUpdatesOnly
)

# Plugin definitions with their download URLs, filenames, and fallback URLs
$plugins = @(
    @{
        Name = "Dynmap"  # World map plugin
        Url = "https://www.spigotmc.org/resources/dynmap%C2%AE.274/download"
        Filename = "Dynmap.jar"
        SpigotId = "274"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/dynmap%C2%AE.274/"
    },
    @{
        Name = "SleepMost"
        Url = "https://www.spigotmc.org/resources/sleep-most-percentage-sleep-plugin-1-8-1-20.60837/download"
        Filename = "SleepMost-5.7.0.jar"
        SpigotId = "60837"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/sleep-most-percentage-sleep-plugin-1-8-1-20.60837/"
    },
    @{
        Name = "EssentialsX"  # Core server functionality
        Url = "https://github.com/EssentialsX/Essentials/releases/latest/download/EssentialsX-2.21.0.jar"
        Filename = "EssentialsX.jar"
        GithubRepo = "EssentialsX/Essentials"
        ManualDownloadUrl = "https://essentialsx.net/downloads.html"
    },
    @{
        Name = "EssentialsXChat"
        Url = "https://github.com/EssentialsX/Essentials/releases/latest/download/EssentialsXChat-2.21.0.jar"
        Filename = "EssentialsXChat.jar"
        GithubRepo = "EssentialsX/Essentials"
        ManualDownloadUrl = "https://essentialsx.net/downloads.html"
    },
    @{
        Name = "EssentialsXProtect"
        Url = "https://github.com/EssentialsX/Essentials/releases/latest/download/EssentialsXProtect-2.21.0.jar"
        Filename = "EssentialsXProtect.jar"
        GithubRepo = "EssentialsX/Essentials"
        ManualDownloadUrl = "https://essentialsx.net/downloads.html"
    },
    @{
        Name = "Minepacks"  # Player backpacks
        Url = "https://www.spigotmc.org/resources/minepacks-backpack-plugin-mc-1-7-1-21.19286/download?version=598940"
        Filename = "Minepacks.jar"
        SpigotId = "19286"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/minepacks-backpack-plugin-mc-1-7-1-21.19286/"
    },
    @{
        Name = "BlockLocker"  # Chest/container locking signs
        Url = "https://www.spigotmc.org/resources/blocklocker.32681/download"
        Filename = "blocklocker-1.14.1.jar"
        SpigotId = "32681"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/blocklocker.32681/"
    },
    @{
        Name = "GriefPrevention"  # Land protection
        Url = "https://www.spigotmc.org/resources/griefprevention.1884/download"
        Filename = "GriefPrevention.jar"
        SpigotId = "1884"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/griefprevention.1884/"
    },
    @{
        Name = "HiddenArmor"  # Armor visibility management
        Url = "https://www.spigotmc.org/resources/hidden-armor.100374/download"
        Filename = "hiddenarmor-1.2.0.jar"
        SpigotId = "100374"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/hidden-armor.100374/"
    },
    @{
        Name = "SkinsRestorer"  # Player skins
        Url = "https://www.spigotmc.org/resources/skinsrestorer.2124/download"
        Filename = "SkinsRestorer.jar"
        SpigotId = "2124"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/skinsrestorer.2124/"
    },
    @{
        Name = "LuckPerms"  # Permissions management
        Url = "https://download.luckperms.net/1520/bukkit/loader/LuckPerms-Bukkit-5.4.102.jar"
        Filename = "LuckPerms-Bukkit-5.5.11.jar"
        ManualDownloadUrl = "https://luckperms.net/download"
    },
    @{
        Name = "AuthMe"  # Authentication
        Url = "https://www.spigotmc.org/resources/authmereloaded.6269/download"
        Filename = "AuthMe-5.6.0.jar"
        SpigotId = "6269"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/authmereloaded.6269/"
    },
    @{
        Name = "ProtocolLib"  # API & packet management
        Url = "https://github.com/dmulloy2/ProtocolLib/releases/latest/download/ProtocolLib.jar"
        Filename = "ProtocolLib.jar"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/protocollib.1997/"
    },
    @{
        Name = "DiscordSRV"  # Discord chat bridge
        Url = "https://github.com/DiscordSRV/DiscordSRV/releases/latest/download/DiscordSRV-Build-1.30.4.jar"
        Filename = "DiscordSRV-Build-1.30.4.jar"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/discordsrv.18494/"
    },
    @{
        Name = "PvPManager"  # Combat log and PvP toggle
        Url = "https://www.spigotmc.org/resources/pvpmanager.845/download"
        Filename = "PvPManager.jar"
        SpigotId = "845"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/pvpmanager.845/"
    },
    @{
        Name = "ChatControl"  # Chat formatting
        Url = "https://www.spigotmc.org/resources/chatcontrol.271/download"
        Filename = "ChatControl-Free-5.9.1.jar"
        SpigotId = "271"
        ManualDownloadUrl = "https://www.spigotmc.org/resources/chatcontrol.271/"
    }
)

# Create plugins directory if missing
$pluginsDir = "plugins"
if (-not (Test-Path $pluginsDir)) {
    New-Item -ItemType Directory -Path $pluginsDir | Out-Null
    Write-Host "Created plugins directory" -ForegroundColor Green
}

function Download-File {
    param(
        [string]$Url,
        [string]$OutputPath,
        [string]$ManualDownloadUrl
    )
    
    try {
        $webClient = New-Object System.Net.WebClient
        $webClient.Headers.Add("User-Agent", "Mozilla/5.0")
        $webClient.DownloadFile($Url, $OutputPath)
        return $true
    }
    catch {
        Write-Host "Automatic download failed. Please download manually from:" -ForegroundColor Yellow
        Write-Host $ManualDownloadUrl -ForegroundColor Cyan
        Write-Host "And place the .jar file in the 'plugins' folder as: $($plugin.Filename)" -ForegroundColor Yellow
        return $false
    }
}

function Get-FileHash256 {
    param([string]$FilePath)
    if (Test-Path $FilePath) {
        return (Get-FileHash -Path $FilePath -Algorithm SHA256).Hash
    }
    return $null
}

foreach ($plugin in $plugins) {
    $pluginPath = Join-Path $pluginsDir $plugin.Filename
    $oldHash = Get-FileHash256 $pluginPath
    
    if (-not (Test-Path $pluginPath) -or -not $CheckUpdatesOnly) {
        Write-Host "Checking/Installing $($plugin.Name)..." -ForegroundColor Yellow
        if (-not (Test-Path $pluginPath)) {
            $tempFile = Join-Path $env:TEMP $plugin.Filename
            if (Download-File -Url $plugin.Url -OutputPath $tempFile) {
                Move-Item -Path $tempFile -Destination $pluginPath -Force
                Write-Host "$($plugin.Name) installed!" -ForegroundColor Green
            }
        } else {
            Write-Host "$($plugin.Name) is already present." -ForegroundColor Cyan
        }
    }
}

Write-Host "`nPlugin setup verification complete!" -ForegroundColor Green
