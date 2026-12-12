--[[!
@fqxn Run Bun!.Tokens.DrawBack
@desc Draws this card face. Add drawing calls inside the returned function.
]]
return function(sObject, D, hDC)
    local tRow       = _tRow;
    local nWidth     = _nCardWidth;
    local nHeight    = _nCardHeight;
    local bDog       = tRow.Name:match("^Bun Foot ") ~= nil;
    local sBorder    = bDog and "Dog" or "Bun";

    --Keep the circular decoration inside the cut and extend the backing into bleed.
    Forge.DrawRectangle(0, 0, nWidth, nHeight, bDog and 0x251219FF or 0x092C2CFF);
    Forge.DrawImageCircular(_pCardSet.."/Images/Border "..sBorder..".png",
        nWidth / 2, nHeight / 2, math.min(nWidth, nHeight) * 0.88);

    --Symbols belong to the game so every card set uses the same artwork.
    Forge.DrawImage("Symbols/"..tRow.Name..".png",
        nWidth * 0.28, nHeight * 0.24, nWidth * 0.44, nHeight * 0.44);
    D.WithScale(nWidth / 2, nHeight * (bDog and 0.72 or 0.68), nWidth / 375 * 2, function()
        Forge.DrawText("TOKENVALUE", 0, 0, tostring(tRow.Value), true, true);
    end);
end
