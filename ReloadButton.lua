-- Reload Button: adds "Reload UI" to the Esc Game Menu, Blizzard style.
local LABEL = "Reload UI"

-- Modern game menu (pooled buttons, InitButtons/AddButton)
if GameMenuFrame and GameMenuFrame.InitButtons and GameMenuFrame.AddButton then
    hooksecurefunc(GameMenuFrame, "InitButtons", function(self)
        self:AddButton(LABEL, function()
            PlaySound(SOUNDKIT.IG_MAINMENU_OPTION)
            ReloadUI()
        end)
        -- Move ours above "Return to Game" so Return stays last
        local ok = pcall(function()
            local mine, ret
            for b in self.buttonPool:EnumerateActive() do
                local t = b:GetText()
                if t == LABEL then mine = b
                elseif t == RETURN_TO_GAME then ret = b end
            end
            if mine and ret and mine.layoutIndex and ret.layoutIndex then
                mine.layoutIndex, ret.layoutIndex = ret.layoutIndex, mine.layoutIndex
                mine.topPadding, ret.topPadding = ret.topPadding, mine.topPadding
                self:MarkDirty()
            end
        end)
    end)
    return
end

-- Older static game menu fallback
local anchor = GameMenuButtonMacros or GameMenuButtonAddons
if not anchor then return end
local btn = CreateFrame("Button", "GameMenuButtonReloadUI", GameMenuFrame, "GameMenuButtonTemplate")
btn:SetText(LABEL)
btn:SetPoint("TOP", anchor, "BOTTOM", 0, -1)
btn:SetScript("OnClick", function()
    PlaySound(SOUNDKIT.IG_MAINMENU_OPTION)
    ReloadUI()
end)
local below = GameMenuButtonLogout
if below then
    below:ClearAllPoints()
    below:SetPoint("TOP", btn, "BOTTOM", 0, -16)
end
GameMenuFrame:HookScript("OnShow", function(self)
    self:SetHeight(self:GetHeight() + btn:GetHeight() + 1)
end)
