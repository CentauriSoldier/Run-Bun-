--[[!
@fqxn Run Bun!.Bun.DrawBack
@desc Draws the intact approved deck back without cropping or a second border.
]]
return function(sObject, D, hDC)
    local nWidth        = _nCardWidth;
    local nHeight       = _nCardHeight;
    local sDeck         = "Bun";
    local pComponents   = _pCardSet.."/Images/Components";

    local pArt          = pComponents.."/Resize/"..sDeck.." Flush Source/Back "..sDeck..".png";
    local nSourceWidth  = 1075;
    local nSourceHeight = 1464;
    local nScale        = math.min(nWidth / nSourceWidth, nHeight / nSourceHeight);
    local nArtWidth     = nSourceWidth * nScale;
    local nArtHeight    = nSourceHeight * nScale;

    --the approved source already includes its border; fit the whole image uniformly
    Forge.DrawRectangle(0, 0, nWidth, nHeight, 0x000000FF);
    Forge.DrawImage(pArt, (nWidth - nArtWidth) / 2, (nHeight - nArtHeight) / 2, nArtWidth, nArtHeight);
end
