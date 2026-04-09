-- This is the main entry point of the World of Warcraft addon.
-- Initialize the addon
local addonName, addonTable = ...

-- Create a frame for event handling
local eventFrame = CreateFrame("Frame")

-- Function to handle events
local function onEvent(self, event, ...)
    if event == "ADDON_LOADED" and ... == addonName then
        Woff_Utils.logMessage("has loaded!")
        -- Create the follow button
        Woff_Utils.createFollowButton()
    end
end

-- Set up event listeners
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:SetScript("OnEvent", onEvent)