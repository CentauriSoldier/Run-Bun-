--[[!
@fqxn Run Bun!.Utility.Draw
@desc Draws Almanac, Choice, and Clockwork cards.
]]
local function drawCard(sObject, D, hDC, nWidth, nHeight)
    local tRow          = _tRow;
    local sType         = tRow.Type;

    --Draw the tracker frame over black, then its configured trait names.
    local sTracker = sType:match("^Trait (%a+)$");
    if (sTracker == "Bun" or sTracker == "Dog") then
        Forge.DrawRectangle(0, 0, nWidth, nHeight, 0x000000FF);
        Forge.DrawImage(_pCardSet.."/Images/Components/Frame "..sType..".png", 0, 0, nWidth, nHeight);

        local tTraits = {};
        for sTrait in pairs(CFG.Trait[sTracker]) do
            tTraits[#tTraits + 1] = sTrait;
        end
        table.sort(tTraits);

        STYLE["INFORMATION"].Prep(D, "");
        local nTextWidth    = 0;
        for _, sTrait in ipairs(tTraits) do
            nTextWidth = math.max(nTextWidth, D.GetTextWidth(sTrait));
        end
        local nTextScale    = math.min(1, nWidth * 0.23000000 / math.max(1, nTextWidth));
        local nRows         = math.ceil(#tTraits / 2);
        local nRowSpacing   = nHeight * 0.51000000 / math.max(1, nRows - 1);
        for nIndex, sTrait in ipairs(tTraits) do
            local bRight    = nIndex > nRows;
            local nRow      = (nIndex - 1) % nRows;
            local nX        = bRight and nWidth * 0.74000000 - D.GetTextWidth(sTrait) * nTextScale or nWidth * 0.24000000;
            local nY        = nHeight * 0.24000000 + nRow * nRowSpacing;
            D.WithScale(nX, nY, nTextScale, function()
                D.DrawText(0, 0, sTrait, Color.RGB(42, 29, 24));
            end);
        end
        return;
    end

    --Center each upright scene in its frame opening without stretching it.
    if (sType == "Choice") then
        local pImages = _pCardSet.."/Images";
        if (tRow.Name == "Yes No") then
            local nSceneHeight = nHeight * 568 / 1464;
            local nYesWidth    = nSceneHeight * 1197 / 658;
            local nNoWidth     = nSceneHeight * 1691 / 930;
            Forge.DrawImage(pImages.."/Choice/Yes.png", (nWidth - nYesWidth) / 2,
                nHeight * 95 / 1464, nYesWidth, nSceneHeight);
            Forge.DrawImage(pImages.."/Choice/No.png", (nWidth - nNoWidth) / 2,
                nHeight * 798 / 1464, nNoWidth, nSceneHeight, 180);
        else
            Forge.DrawImage(pImages.."/Choice/"..tRow.Name..".png", 0, 0, nWidth, nHeight);
        end
        Forge.DrawImage(pImages.."/Components/Frame Choice.png", 0, 0, nWidth, nHeight);
        return;
    end

    --the Clockwork interval tracker is already a complete illustrated card
    if (sType == "Interval") then
        Forge.DrawImage(_pCardSet.."/Images/Clockwork/"..tRow.Name..".png", 0, 0, nWidth, nHeight);
        return;
    end

    --day illustrations sit beneath the shared frame; rules are not authored yet
    if (sType == "Almanac") then
        local pImages      = _pCardSet.."/Images";
        local sCreature    = tRow.Name:gsub("^Day of the ", "");
        Forge.DrawImageCropped(pImages.."/Almanac/"..tRow.Name..".png",
            nWidth * 0.50000000, nHeight * 0.44044444,
            nWidth * 0.79393939, nHeight * 0.36711111);
        Forge.DrawImage(pImages.."/Components/Frame Almanac.png", 0, 0, nWidth, nHeight);
        Forge.DrawTextCurved("ALMANACNAME", nWidth / 2, nHeight * 0.083,
            "day of the", nWidth * 0.72727273);
        Forge.DrawText("ALMANACNAMELARGE", nWidth / 2, nHeight * 0.19555556, sCreature, true, true);
        return;
    end
end

--Source size and offsets to the fitting bounds (left, top, right, bottom).
local tFrameBounds = {
    Almanac       = {825, 1125, 4, 4, 3, 3},
    Interval      = {1049, 1500, 3, 3, 2, 7},
    ["Trait Bun"] = {825, 1125, 40, 45, 44, 54},
    ["Trait Dog"] = {1074, 1464, 15, 4, 16, 4},
};

--Place the visible frame 12 pixels inside the Poker cut at 825 x 1125.
return function(sObject, D, hDC)
    local nInsetX = _nCardWidth * 49.5 / 825;
    local nInsetY = _nCardHeight * 49.5 / 1125;
    local nWidth  = _nCardWidth - 2 * nInsetX;
    local nHeight = _nCardHeight - 2 * nInsetY;
    local nScale  = nWidth / _nCardWidth;
    local tFrame  = tFrameBounds[_tRow.Type];
    if (tFrame) then
        local nSourceW, nSourceH, nLeft, nTop, nRight, nBottom = table.unpack(tFrame);
        local nScaleX = nWidth / (nSourceW - nLeft - nRight);
        local nScaleY = nHeight / (nSourceH - nTop - nBottom);
        --Keep Interval and Trait Dog proportional and center their full visible height.
        if (_tRow.Type == "Interval" or _tRow.Type == "Trait Dog") then
            nScaleY = nScaleX;
            nInsetY = (_nCardHeight - (nSourceH - nTop - nBottom) * nScaleY) / 2;
        end
        nInsetX = nInsetX - nLeft * nScaleX;
        nInsetY = nInsetY - nTop * nScaleY;
        nWidth  = nSourceW * nScaleX;
        nHeight = nSourceH * nScaleY;
    end
    D.WithScale(nInsetX, nInsetY, nScale, function()
        drawCard(sObject, D, hDC, nWidth / nScale, nHeight / nScale);
    end);
end
