# Server Setup Sync & 100% Reproducibility Design Spec

**Date**: 2026-08-01  
**Target Server**: Minecraft Spigot 1.21.5 (Java 17+)

## Goal
Ensure that any user cloning `git@github.com:ihsanberahim/minecraft-java-workspace.git` can run `setup-spigot.ps1` (or `install-plugins.ps1`) and spin up a 100% identical Minecraft server environment, including exact plugins, server properties, and plugin configurations.

## Architecture Strategy
1. **Lightweight Git Repository**: Heavy binary files (`*.jar`, Spigot compilation artifacts, world chunk data) are gitignored.
2. **Deterministic Plugin Script**: `install-plugins.ps1` is updated to define and download exact plugin `.jar` files (AuthMe, BlockLocker, ChatControl, DiscordSRV, Dynmap, EssentialsX, GriefPrevention, HiddenArmor, LuckPerms, Minepacks, ProtocolLib, PvPManager, SleepMost, SkinsRestorer) with SHA256 integrity verification.
3. **Tracked Configurations**: All server configurations (`server.properties`, `spigot.yml`, `bukkit.yml`, `commands.yml`) and plugin settings folders (`plugins/<PluginName>/*.yml`) are committed to Git so settings are preserved 100%.

## Git Ignore Policy (`.gitignore`)
- Ignore server/plugin `.jar` files
- Ignore `world*` data folders
- Ignore runtime logs (`logs/`, `crash-reports/`)
- Ignore private user state (`ops.json`, `whitelist.json`, `usercache.json`, `plugins/AuthMe/authme.db`)

## Verification Plan
1. Backup server files to `backup_YYYY-MM-DD_HHmm`.
2. Run `install-plugins.ps1 -CheckUpdatesOnly` to verify all download URLs.
3. Verify Git status tracks all configuration files under `plugins/`.
