--[[!
@fqxn Run Bun!.Tokens.DrawBack
@desc Draws this card face. Add drawing calls inside the returned function.
]]
return function(sObject, D, hDC)
    local tRow       = _tRow;
    local nWidth     = _nCardWidth;
    local nHeight    = _nCardHeight;
    local sSymbol, sCount = tRow.Name:match("^(.*) (%d+)$");
    sSymbol = sSymbol or tRow.Name;

    if (sSymbol == "Coin Bun" or sSymbol == "Coin Dog") then
        local bDogCoin  = sSymbol == "Coin Dog";
        local nDiameter = math.min(nWidth, nHeight) * 0.72;
        local nX, nY    = nWidth / 2, nHeight / 2;

        Forge.DrawRectangle(0, 0, nWidth, nHeight, bDogCoin and 0x30201BFF or 0x494749FF);
        Forge.DrawImage("Symbols/"..sSymbol..".png",
            nX - nDiameter / 2, nY - nDiameter / 2, nDiameter, nDiameter);

        --Center each stamp in the gap between a gear and the upper inscription.
        if (sCount and sCount ~= "1") then
            local sStyle  = bDogCoin and "COINDOGSTAMP" or "COINBUNSTAMP";
            --Match the engraved bands in the 1254 px artwork.
            local nScale   = nDiameter / 1254;
            local nStampX  = nX - 7 * nScale;
            local nStampY  = nY - (bDogCoin and 2 or 9) * nScale;
            local nRadius  = (bDogCoin and 492 or 500) * nScale;
            local tAngles  = bDogCoin and {-61, 61} or {-66, 67};
            for _, nAngle in ipairs(tAngles) do
                D.WithRotation(nStampX, nStampY, nAngle, function()
                    Forge.DrawTextCurved(sStyle, 0, -nRadius, "x"..sCount, nRadius);
                end);
            end
        end
        return;
    end


    local bDog       = sSymbol:match("^Bun Foot ") ~= nil;
    local sBorder    = bDog and "Dog" or "Bun";

    --Keep the circular decoration inside the cut and extend the backing into bleed.
    Forge.DrawRectangle(0, 0, nWidth, nHeight, bDog and 0x251219FF or 0x092C2CFF);
    Forge.DrawImageCircular(_pCardSet.."/Images/Border "..sBorder..".png",
        nWidth / 2, nHeight / 2, math.min(nWidth, nHeight) * 0.88);

    --Symbols belong to the game so every card set uses the same artwork.
    Forge.DrawImage("Symbols/"..sSymbol..".png",
        nWidth * 0.28, nHeight * 0.24, nWidth * 0.44, nHeight * 0.44);
    if (sCount and sCount ~= "1") then
        D.WithScale(nWidth / 2, nHeight * (bDog and 0.72 or 0.68), nWidth / 375 * 2, function()
            Forge.DrawText("TOKENVALUE", 0, 0, "x"..sCount, true, true);
        end);
    end
end
