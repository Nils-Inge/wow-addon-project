local utils = {}

function utils.formatString(str, ...)
    return string.format(str, ...)
end

function utils.logMessage(message)
    print("[Woff] " .. message)
end

-- Create a follow button with wolf texture
function utils.createFollowButton()
    local button = CreateFrame("Button", "WoffFollowButton", UIParent, "UIPanelButtonTemplate")
    button:SetSize(40, 40)
    button:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    button:SetText("")
    
    -- Add wolf icon texture
    local icon = button:CreateTexture("WoffFollowIcon", "OVERLAY")
    icon:SetAllPoints(button)
    icon:SetTexture("Interface\\Icons\\inv_pet_wolf_grey")
    icon:SetTexCoord(0.1, 0.9, 0.1, 0.9)
    
    -- Tooltip
    button:SetScript("OnEnter", function()
        GameTooltip:SetOwner(button, "ANCHOR_TOP")
        GameTooltip:SetText("Woff - Follow Target", 1, 1, 1)
        GameTooltip:AddLine("Click to follow your target", 0.8, 0.8, 0.8)
        GameTooltip:Show()
    end)
    
    button:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)
    
    button:SetScript("OnClick", function()
        SlashCmdList["FOLLOW"]("")
        utils.logMessage("Woff is on the hunt!")
    end)
    
    return button
end

_G["Woff_Utils"] = utils
return utils