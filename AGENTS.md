# Agent Instructions: Minecraft Spigot Server Project

Welcome to the Minecraft Spigot Server project. This document outlines the directory structure, repository scripts, mandatory safety rules (SOPs), and troubleshooting guidelines. You must read and follow this guide before making any changes.

---

## 1. Project Overview & Directory Map

This repository manages a Minecraft Spigot Server with a target version of **1.21.5** running on **Java 17 or later**.

### Core Folder Structure
- `BuildTools/`: Contains Spigot's `BuildTools.jar` and temporary compilation assets.
- `plugins/`: Contains installed Minecraft server plugin `.jar` files and their configuration folders.
- `world/`, `world_nether/`, `world_the_end/`: Core server world data folders.
- `logs/`: Holds server console and running logs.
- `crash-reports/`: Holds generated server crash reports.

---

## 2. Scripts & Automation Guide

The repository includes several PowerShell and batch scripts to automate server setup, plugin management, and upgrades/downgrades:

### Setup Spigot (`setup-spigot.ps1`)
- **Purpose**: Creates the `BuildTools` folder, downloads the official BuildTools, compiles the latest Spigot server jar, and sets up `start-server.bat`.
- **Usage**: Run via PowerShell:
  ```powershell
  .\setup-spigot.ps1
  ```

### Install/Update Plugins (`install-plugins.ps1`)
- **Purpose**: Automates download, verification, and hash-checking of essential plugins (Dynmap, BetterSleeping, EssentialsX, Minepacks, LockettePro, GriefPrevention, HideArmor, SkinsRestorer, LuckPerms, AuthMe).
- **Usage**:
  - Run to check and install/update all defined plugins:
    ```powershell
    .\install-plugins.ps1
    ```
  - Run to only check for updates without installing:
    ```powershell
    .\install-plugins.ps1 -CheckUpdatesOnly
    ```

### Start Server (`start-server.bat`)
- **Purpose**: Launches the Spigot server with 2GB memory allocation.
- **Usage**: Run via cmd/shell:
  ```cmd
  start-server.bat
  ```

---

## 3. Mandatory Guardrails & SOPs

To prevent server corruption, configuration loss, or version mismatches, all agents must strictly follow these rules:

### A. Backup Policy (CRITICAL)
- **Rule**: You MUST create a full backup BEFORE running setup/downgrade scripts, installing/updating plugins, modifying worlds, or changing configuration files.
- **Backup Procedure**:
  1. Create a folder named `backup_YYYY-MM-DD_HHmm` in the root workspace.
  2. Copy all `world*` folders, `plugins/`, `*.yml`, `*.json`, and `*.properties` files into it.

### B. Plugin Management
- **Rule**: Verify compatibility with the target version (1.21.5) before adding new plugins.
- **Rule**: Do not start or run the server if any plugin configurations are corrupted or have syntax errors. Check configs under `plugins/<PluginName>/` using a YAML validator or standard parser first.

### C. Version & Environment Alignment
- **Rule**: Ensure Java version is compatible (Java 17 or later).
- **Rule**: Keep server jar versions aligned with the Spigot target version (1.21.5) or whatever version is defined as target in active scripts.

### D. Log Housekeeping
- **Rule**: Keep the workspace clean. Clean up accumulated JVM crash reports (`hs_err_pid*.log`) and replay logs (`replay_pid*.log`) once they have been analyzed and are no longer needed. Do not commit these files to git.

---

## 4. Troubleshooting & Crash Log Analysis

When troubleshooting server crashes:
1. Check the latest logs in the `logs/` directory (e.g., `logs/latest.log`).
2. Search for stack traces or error lines starting with `[Server thread/WARN]` or `[Server thread/ERROR]`.
3. Check `crash-reports/` for detailed diagnostics of server-side thread hangs or tick issues.
4. For JVM-level crashes (e.g., native access violations, OutOfMemory errors), locate `hs_err_pid*.log` and analyze the crash reason (under `# A fatal error has been detected...`). Clean these logs once resolved.
