# WoW Addon Project - Multi-Addon Structure

A modular World of Warcraft addon development project supporting multiple independent addons with shared utilities.

## Project Structure

```
wow-addon-project/
├── README.md                      # Project overview
├── docs/                         # Documentation
│   ├── STRUCTURE.md             # This file - project structure guide
│   └── ADDON_TEMPLATE.md        # Template for creating new addons
├── shared/                       # Shared utilities used by all addons
│   └── common.lua               # Common logging, formatting, tooltips
├── addons/                       # All addon folders
│   ├── woff/                    # Example addon: Woff (Follow button)
│   │   ├── woff.toc             # Addon metadata (loaded first by WoW)
│   │   └── src/
│   │       ├── main.lua         # Addon entry point
│   │       ├── config.lua       # Addon configuration
│   │       └── utils.lua        # Addon-specific utilities
│   └── [new-addon]/             # Create new addons here
│       ├── newaddon.toc
│       └── src/
│           ├── main.lua
│           ├── config.lua
│           └── utils.lua
└── .pkgmeta                     # Packaging metadata (if publishing)
```

## How It Works

### Loading Order
1. WoW reads the `.toc` file in each addon folder
2. Each addon's `.toc` file lists its files in load order
3. **shared/common.lua loads first** (included in each .toc)
4. Then addon-specific files load
5. Each addon is independent and can be loaded/unloaded separately

### Shared Utilities (shared/common.lua)
All addons can use these common functions:
- `WoWAddons_Common.logMessage(addonName, message)` - Log with addon prefix
- `WoWAddons_Common.formatString(str, ...)` - String formatting
- `WoWAddons_Common.createBasicTooltip(frame, title, description)` - Create tooltips

### Per-Addon Utilities
Each addon has its own `utils.lua` and `config.lua` for specific functionality. Example: Woff's wolf button.

## Creating a New Addon

1. **Create folder structure:**
   ```
   addons/[addon-name]/
   ├── [addon-name].toc
   └── src/
       ├── main.lua
       ├── config.lua
       └── utils.lua
   ```

2. **Copy template files** from `addons/woff/` and modify

3. **Update .toc file:**
   ```
   ## Interface: 20505
   ## Title: Your Addon Name
   ## Notes: Description here
   ## Version: 1.0.0
   ## Author: Your Name
   ## Dependencies: 
   
   ## Files:
   src/config.lua
   src/utils.lua
   src/main.lua
   ```

4. **Install in WoW:**
   - Create symlink or copy `addons/[addon-name]/` to WoW's `Interface/AddOns/` folder

## Installation

For each addon you want to use:

**Option 1: Symlink (Recommended for Development)**
```powershell
# PowerShell (Admin)
New-Item -ItemType SymbolicLink `
  -Path "C:\Program Files (x86)\World of Warcraft Edition\_retail_\Interface\AddOns\Woff" `
  -Target "d:\Projekt\wow\WoWtest\wow-addon-project\addons\woff"
```

**Option 2: Copy Folder**
```powershell
Copy-Item "d:\Projekt\wow\WoWtest\wow-addon-project\addons\woff" `
  -Destination "C:\Program Files (x86)\World of Warcraft Edition\_retail_\Interface\AddOns\" `
  -Recurse
```

## Version Info

- **Game Version**: Burning Crusade Anniversary (patch 2.5.5)
- **Interface**: 20505
- **Current Addons**: Woff (v1.0.0)

## Contributing

When adding new addons:
1. Follow the folder structure strictly
2. Use `WoWAddons_Common` functions where possible
3. Prefix global variables with the addon name (e.g., `Woff_Utils`)
4. Document addon features in `docs/`
