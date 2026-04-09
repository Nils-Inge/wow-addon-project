-- Shared utilities for all addons
local common = {}

-- Common string formatting function
function common.formatString(str, ...)
    return string.format(str, ...)
end

-- Common logging function with addon prefix
function common.logMessage(addonName, message)
    print("[" .. addonName .. "] " .. message)
end

-- Common tooltip handler
function common.createBasicTooltip(frame, title, description)
    frame:SetScript("OnEnter", function()
        GameTooltip:SetOwner(frame, "ANCHOR_TOP")
        GameTooltip:SetText(title, 1, 1, 1)
        if description then
            GameTooltip:AddLine(description, 0.8, 0.8, 0.8)
        end
        GameTooltip:Show()
    end)
    
    frame:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)
end

_G["WoWAddons_Common"] = common
return common
