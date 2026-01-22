-- NAMESPACE / CLASS: BlockTradesFix   
-- OPTIONS: BlockTradesFix_Options      

BlockTradesFix = CreateFrame("Frame")

do -- Private Scope
    local ADDON_NAME = "BlockTradesFix"
    local DEFAULT_SETTINGS_VALUE = 0 -- default to 0 to allow trades

    local defaults = {
        ["settingsValue"] = DEFAULT_SETTINGS_VALUE,
    }

    -- REGISTER EVENTS
    BlockTradesFix:RegisterEvent("ADDON_LOADED")

    BlockTradesFix:SetScript("OnEvent", function(self, event, arg1, ...) onEvent(self, event, arg1, ...) end);

    function onEvent(self, event, arg1)
        if event == "ADDON_LOADED" then
            if arg1 == ADDON_NAME then
                Init()
            end
        end
    end
  
    function Init()
        BlockTradesFix_Options = BlockTradesFix_Options or AddonUtils:deepcopy(defaults)
        for key,value in pairs(defaults) do
            if BlockTradesFix_Options[key] == nil then
                BlockTradesFix_Options[key] = value
            end
        end

        BlockTradesFix:SetScript("OnUpdate", onUpdate)
        BlockTradesFix:Show() -- Starts the OnUpdate loop
        BlockTradesFix:Refresh() -- Set the initial state based on saved settings
    end

    local timeElapsed = 0
    function onUpdate(self, sinceLastUpdate)
        timeElapsed = timeElapsed + sinceLastUpdate
        if timeElapsed > 5 then
            timeElapsed = AddonUtils:modulus(timeElapsed, 5)
            BlockTradesFix:Refresh()
        end
    end

    function BlockTradesFix:Refresh()
        local expectedValue = BlockTradesFix_Options.settingsValue or DEFAULT_SETTINGS_VALUE

        -- If the setting does not match the currently expected value, update the game setting/CVar
        if tonumber(GetCVar("blockTrades")) ~= expectedValue then
            SetCVar("blockTrades", expectedValue)
        end
    end

end