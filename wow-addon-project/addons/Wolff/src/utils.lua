-- Wolff addon utilities
local utils = {}
local common = WoWAddons_Common

function utils.logMessage(message)
    common.logMessage("Wolff", message)
end

-- Create a movable window with wolf button
function utils.createFollowWindow(posX, posY)
    -- Create main window frame
    local window = CreateFrame("Frame", "WolffWindow", UIParent)
    window:SetWidth(70)
    window:SetHeight(70)
    
    -- Create background texture
    local bg = window:CreateTexture("WolffWindowBG", "BACKGROUND")
    bg:SetAllPoints(window)
    bg:SetTexture("Interface\\Tooltips\\UI-Tooltip-Background")
    bg:SetAlpha(0.8)
    
    -- Create border texture
    local border = window:CreateTexture("WolffWindowBorder", "BORDER")
    border:SetAllPoints(window)
    border:SetTexture("Interface\\Tooltips\\UI-Tooltip-Border")
    border:SetAlpha(0.8)
    
    -- Set position (center of screen by default)
    if posX and posY then
        window:SetPoint("CENTER", UIParent, "BOTTOMLEFT", posX, posY)
    else
        window:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    end
    
    -- Make window movable
    window:SetMovable(true)
    window:EnableMouse(true)
    window:RegisterForDrag("LeftButton")
    window:SetScript("OnDragStart", function(self)
        self:StartMoving()
    end)
    window:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        -- Save position
        local point, _, relPoint, x, y = self:GetPoint()
        WolffDB.windowX = x
        WolffDB.windowY = y
        utils.logMessage("Position saved!")
    end)
    
    -- Create follow button inside the window (simple button)
    local button = CreateFrame("Button", "WolffFollowButton", window)
    button:SetWidth(60)
    button:SetHeight(60)
    button:SetPoint("CENTER", window, "CENTER", 0, 0)
    
    -- Add wolf icon texture
    local icon = button:CreateTexture("WolffFollowIcon", "ARTWORK")
    icon:SetAllPoints(button)
    icon:SetTexture("Interface\\Icons\\inv_pet_wolf_grey")
    
    -- Add button normal state texture (dark background)
    local normalTex = button:CreateTexture("WolffButtonNormal", "BACKGROUND")
    normalTex:SetAllPoints(button)
    normalTex:SetTexture("Interface\\Buttons\\UI-Quickslot-Depress")
    normalTex:SetAlpha(0.9)
    
    -- Add button highlight (lighter on hover)
    local highlightTex = button:CreateTexture("WolffButtonHighlight", "HIGHLIGHT")
    highlightTex:SetAllPoints(button)
    highlightTex:SetTexture("Interface\\Buttons\\UI-Quickslot")
    highlightTex:SetAlpha(0.6)
    
    -- Button hover/tooltip
    button:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText("Wolff - Follow", 1, 1, 1)
        GameTooltip:AddLine("Click to follow target", 0.8, 0.8, 0.8)
        GameTooltip:AddLine("Drag window to move", 0.8, 0.8, 0.8)
        GameTooltip:Show()
    end)
    
    button:SetScript("OnLeave", function(self)
        GameTooltip:Hide()
    end)
    
    button:SetScript("OnClick", function(self)
        SlashCmdList["FOLLOW"]("")
        utils.logMessage("Wolff is on the hunt!")
    end)
    
    window:Show()
    return window
end

_G["Wolff_Utils"] = utils
return utils
