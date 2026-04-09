-- Wolff addon - Main entry point
local addonName, addonTable = ...

-- Initialize SavedVariables
WolffDB = WolffDB or {}
WolffDB.windowX = WolffDB.windowX or 0
WolffDB.windowY = WolffDB.windowY or 0

-- Create a frame for event handling
local eventFrame = CreateFrame("Frame")

-- Function to handle events
local function onEvent(self, event, ...)
    if event == "ADDON_LOADED" and ... == addonName then
        Wolff_Utils.logMessage("Addon has loaded! Position: (" .. WolffDB.windowX .. ", " .. WolffDB.windowY .. ")")
        -- Create the follow window with saved position
        Wolff_Utils.createFollowWindow(WolffDB.windowX, WolffDB.windowY)
    end
end

-- Set up event listeners
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:SetScript("OnEvent", onEvent)
