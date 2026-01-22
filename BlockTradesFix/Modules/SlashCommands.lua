-- COMMANDS
SLASH_BTF1 = '/blocktradesfix';
SLASH_BTF2 = '/blocktrades';
SLASH_BTF3 = '/btf';

function SlashCmdList.BTF(msg, editbox)
    local cmd = msg:lower()

    if cmd == "block" then
        print("Block Trades Fix - Blocking trades.")
        BlockTradesFix_Options.settingsValue = 1
        BlockTradesFix:Refresh()
    elseif cmd == "allow" then
        print("Block Trades Fix - Allowing trades.")
        BlockTradesFix_Options.settingsValue = 0
        BlockTradesFix:Refresh()
    elseif cmd == "" or cmd == "help" then
        print("Block Trades Fix - Currently set to: " .. (BlockTradesFix_Options.settingsValue == 1 and "BLOCK" or "ALLOW") .. " trades.")
        print("-- /btf block - BLOCKS trades and keeps the setting updated.")
        print("-- /btf allow - ALLOWS trades and keeps the setting updated.")
    end
end
