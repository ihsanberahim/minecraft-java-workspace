# Server Sync & 100% Reproducibility Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ensure 100% identical Minecraft 1.21.5 server setup when cloning this repository by standardizing `.gitignore`, updating `install-plugins.ps1` for 13 active plugins, tracking configuration files in Git, and verifying setup execution.

**Architecture:** Heavy binary `.jar` files and world chunk databases are ignored in Git, while plugin URLs with SHA256 checks are managed via PowerShell (`install-plugins.ps1`) and configuration folders under `plugins/` are tracked directly in Git.

**Tech Stack:** PowerShell 7 / Windows PowerShell, Git, Spigot 1.21.5 (Java 17+)

## Global Constraints
- Target Spigot Version: 1.21.5
- Java Version: Java 17 or higher
- Rule Alignment: Strict adherence to backup policy in `AGENTS.md` before file changes.

---

### Task 1: Create Complete `.gitignore` Rule Set

**Files:**
- Create: `E:\minecraft-server\.gitignore`

**Interfaces:**
- Consumes: Workspace root structure
- Produces: Exclusion list for binary jars, temporary BuildTools artifacts, world data, logs, and sensitive DB files.

- [ ] **Step 1: Write `.gitignore` content**

Create `.gitignore` with exact patterns for Minecraft server repository:
```gitignore
# Minecraft Server Engine & Binaries
*.jar
BuildTools/
bundler/
libraries/
versions/
spigot-old.jar

# Server World Data & Runtime Logs
world/
world_nether/
world_the_end/
logs/
crash-reports/

# Runtime caches & state files
usercache.json
usercache copy.json
banned-ips.json
banned-players.json
ops.json
whitelist.json
hs_err_pid*.log
replay_pid*.log

# Plugin Jars and Dynamic Data
plugins/*.jar
plugins/*/data/
plugins/AuthMe/authme.db
plugins/Dynmap/web/tiles/
plugins/PluginMetrics/
plugins/bStats/
plugins/_old/
```

- [ ] **Step 2: Commit `.gitignore`**

```bash
git add .gitignore
git commit -m "chore: add .gitignore for minecraft server binaries and dynamic data"
```

---

### Task 2: Update `install-plugins.ps1` for 13 Active Plugins

**Files:**
- Modify: `E:\minecraft-server\install-plugins.ps1`

**Interfaces:**
- Consumes: Plugin download metadata array
- Produces: Fully automated download & SHA256 integrity verification script for: AuthMe, BlockLocker, ChatControl, DiscordSRV, Dynmap, EssentialsX, GriefPrevention, HiddenArmor, LuckPerms, Minepacks, ProtocolLib, PvPManager, SleepMost, SkinsRestorer.

- [ ] **Step 1: Update plugin definitions array in `install-plugins.ps1`**

Ensure `install-plugins.ps1` defines:
- Dynmap
- SleepMost (replacing BetterSleeping)
- EssentialsX (with EssentialsXChat and EssentialsXProtect support)
- Minepacks
- BlockLocker (replacing LockettePro)
- GriefPrevention
- HiddenArmor
- SkinsRestorer
- LuckPerms
- AuthMe
- ProtocolLib
- DiscordSRV
- PvPManager
- ChatControl

- [ ] **Step 2: Dry-run test script using `-CheckUpdatesOnly`**

Run: `powershell -ExecutionPolicy Bypass -File .\install-plugins.ps1 -CheckUpdatesOnly`
Expected: Outputs plugin status check results cleanly for all plugins.

- [ ] **Step 3: Commit `install-plugins.ps1`**

```bash
git add install-plugins.ps1
git commit -m "feat: update install-plugins.ps1 to manage 13 active server plugins"
```

---

### Task 3: Stage and Track Server & Plugin Configuration Files

**Files:**
- Modify/Stage: `server.properties`, `spigot.yml`, `bukkit.yml`, `commands.yml`, `plugins/*/*.yml`

**Interfaces:**
- Consumes: Local plugin configuration directories
- Produces: Tracked YAML/properties files in Git repository.

- [ ] **Step 1: Perform full pre-commit backup per `AGENTS.md` rule**

Run backup procedure creating `backup_YYYY-MM-DD_HHmm` folder.

- [ ] **Step 2: Stage tracked configuration files**

```bash
git add server.properties spigot.yml bukkit.yml commands.yml plugins/
```

- [ ] **Step 3: Verify staged files match gitignore rules**

Run: `git status -s`
Expected: Only text `.yml`, `.properties`, `.json` configuration files are staged; no `.jar` files or world data staged.

- [ ] **Step 4: Commit configuration files**

```bash
git commit -m "feat: track server and plugin configuration files for 100% reproducible setup"
```

---

### Task 4: Final Verification & Handoff

- [ ] **Step 1: Test clean execution of plugin installer**
- [ ] **Step 2: Push changes to remote origin master (if desired)**
