# Creating a New WoW Addon - Template

Follow these steps to create a new addon in this project:

## 1. Create Folders

Create this structure in `addons/[addon-name]/`:
```
addons/my-new-addon/
├── mynewaddon.toc
└── src/
    ├── main.lua
    ├── config.lua
    └── utils.lua
```

## 2. Create .toc File

**File:** `addons/[addon-name]/[addon-name].toc`

```lua
## Interface: 20505
## Title: My New Addon
## Notes: Description of what your addon does
## Version: 1.0.0
## Author: Your Name
## Dependencies: 

## Files:
src/config.lua
src/utils.lua
src/main.lua
```

> **Important:** Change `Interface: 20505` if targeting a different WoW version

## 3. Create config.lua

**File:** `addons/[addon-name]/src/config.lua`

```lua
-- MyAddon Configuration
local config = {}

config.addonName = "MyAddon"
config.version = "1.0.0"

config.defaultSettings = {
    settingOne = true,
    settingTwo = 10,
}

return config
```

## 4. Create utils.lua

**File:** `addons/[addon-name]/src/utils.lua`

```lua
-- MyAddon Utilities
local utils = {}
local common = WoWAddons_Common  -- Use shared utilities

function utils.logMessage(message)
    common.logMessage("MyAddon", message)  -- Logs: [MyAddon] message
end

-- Add your addon-specific functions here
function utils.doSomething()
    utils.logMessage("Doing something!")
end

_G["MyAddon_Utils"] = utils  -- Make available globally
return utils
```

## 5. Create main.lua

**File:** `addons/[addon-name]/src/main.lua`

```lua
-- MyAddon - Main Entry Point
local addonName, addonTable = ...

-- Create a frame for event handling
local eventFrame = CreateFrame("Frame")

-- Function to handle events
local function onEvent(self, event, ...)
    if event == "ADDON_LOADED" and ... == addonName then
        MyAddon_Utils.logMessage("Addon has loaded!")
        -- Initialize your addon features here
    end
end

-- Set up event listeners
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:SetScript("OnEvent", onEvent)
```

## 6. Install the Addon

Link or copy your addon folder to WoW's AddOns directory:

**Example:** For Burning Crusade Anniversary Edition
```powershell
# Create symlink (requires admin PowerShell)
New-Item -ItemType SymbolicLink `
  -Path "C:\Program Files (x86)\World of Warcraft Edition\_retail_\Interface\AddOns\MyAddon" `
  -Target "d:\Projekt\wow\WoWtest\wow-addon-project\addons\my-new-addon"
```

## 7. Test in Game

1. Launch WoW and go to Addons menu
2. Find "MyAddon" in the list
3. Check the chat for your debug messages
4. You should see: `[MyAddon] Addon has loaded!`

## Tips

- **Namespacing**: Always prefix global variables with your addon name to avoid conflicts
  - ✅ Good: `MyAddon_Utils`, `MyAddon_Config`
  - ❌ Bad: `utils`, `config`

- **Logging**: Use `MyAddon_Utils.logMessage()` instead of `print()` for consistency

- **Shared Code**: Use `WoWAddons_Common` functions for tooltip, logging, and formatting

- **WoW Functions**: The following WoW API functions are available in TBC (20505):
  - `CreateFrame()` - Create UI frames
  - `GameTooltip` - Show tooltips
  - `SlashCmdList` - Register slash commands
  - Event system - `RegisterEvent()`, `SetScript("OnEvent", ...)`

## Example: Simple Command Addon

```lua
-- main.lua
local addonName, addonTable = ...
local eventFrame = CreateFrame("Frame")

local function onEvent(self, event, ...)
    if event == "ADDON_LOADED" and ... == addonName then
        MyAddon_Utils.setupSlashCommand()
    end
end

eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:SetScript("OnEvent", onEvent)
```

```lua
-- utils.lua
local utils = {}
local common = WoWAddons_Common

function utils.logMessage(message)
    common.logMessage("MyAddon", message)
end

function utils.setupSlashCommand()
    _G["SLASH_MYADDON1"] = "/myaddon"
    _G["SLASH_MYADDON2"] = "/ma"
    SlashCmdList["MYADDON"] = function(msg)
        utils.logMessage("Command executed: " .. msg)
    end
    utils.logMessage("Slash commands registered!")
end

_G["MyAddon_Utils"] = utils
return utils
```

Then use in-game:
```
/myaddon test
```

Output: `[MyAddon] Command executed: test`

## Troubleshooting

**Addon won't load:**
- Check the .toc file has correct Interface version
- Check file paths in .toc match actual files
- Check WoW error logs in `\Logs\`

**Can't find my function:**
- Make sure you exported it with `_G["AddonName_Utils"] = utils`
- Check spelling in main.lua matches

**Slash commands not working:**
- Verify `SlashCmdList` name matches the `SLASH_` variable
- Check function is called during `ADDON_LOADED` event
