--[[!
@fqxn Run Bun!.Alpha.Draw
@desc Draws this card face. Add drawing calls inside the returned function.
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

    --Choice scenes already include their opposite-facing Yes and No labels
    if (sType == "Choice") then
        local pImages = _pCardSet.."/Images";
        Forge.DrawImage(pImages.."/Choice/"..tRow.Name..".png", 0, 0, nWidth, nHeight);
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

    --artwork bounds scaled to the current card dimensions
    local tArtBounds = {
        Bun     = {X = nWidth * 0.05333333, Y = nHeight * 0.16355556, Width = nWidth * 0.89333333, Height = nHeight * 0.43822222},
        Dog     = {X = nWidth * 0.06181818, Y = nHeight * 0.17066667, Width = nWidth * 0.86787879, Height = nHeight * 0.43111111},
        Chase   = {X = nWidth * 0.05575758, Y = nHeight * 0.16888889, Width = nWidth * 0.88727273, Height = nHeight * 0.43022222},
        Lure    = {X = nWidth * 0.05696970, Y = nHeight * 0.17244444, Width = nWidth * 0.88484848, Height = nHeight * 0.42755556},
        Nice    = {X = nWidth * 0.05212121, Y = nHeight * 0.16266667, Width = nWidth * 0.89212121, Height = nHeight * 0.43911111},
        Nasty   = {X = nWidth * 0.05818182, Y = nHeight * 0.16888889, Width = nWidth * 0.88363636, Height = nHeight * 0.42577778},
        Panic   = {X = nWidth * 0.06303030, Y = nHeight * 0.16888889, Width = nWidth * 0.86909091, Height = nHeight * 0.42755556},
        Startle = {X = nWidth * 0.06787879, Y = nHeight * 0.17955556, Width = nWidth * 0.86545455, Height = nHeight * 0.41600000},
        Prowl   = {X = nWidth * 0.08000000, Y = nHeight * 0.18133333, Width = nWidth * 0.84242424, Height = nHeight * 0.40711111},
        Scrounge = {X = nWidth * 0.08000000, Y = nHeight * 0.18133333, Width = nWidth * 0.84242424, Height = nHeight * 0.40711111},
        Prep    = {X = nWidth * 0.08848485, Y = nHeight * 0.18400000, Width = nWidth * 0.82424242, Height = nHeight * 0.37866667},
        Guard   = {X = nWidth * 0.15705932, Y = nHeight * 0.19771863, Width = nWidth * 0.68504595, Height = nHeight * 0.38783270},
        Scavenge = {X = nWidth * 0.08007449, Y = nHeight * 0.18442623, Width = nWidth * 0.83798883, Height = nHeight * 0.40300546},
    };

    --name positions scaled to the current card dimensions
    local tNamePositions = {
        Bun     = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Dog     = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Chase   = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Lure    = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Nice    = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Nasty   = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Panic   = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Startle = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Prowl   = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Scrounge = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Prep    = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
        Guard   = {X = nWidth / 2, Y = (nHeight / 2) * 0.240},
        Scavenge = {X = nWidth / 2, Y = (nHeight / 2) * 0.215},
    };

    --type positions scaled to the current card dimensions; Bun and Dog X mark the right edge
    local tTypePositions = {
        Bun     = {X = nWidth * 0.90000000, Y = nHeight * 0.64444444},
        Dog     = {X = nWidth * 0.90000000, Y = nHeight * 0.64000000},
        Chase   = {X = nWidth / 2, Y = nHeight * 0.64000000},
        Lure    = {X = nWidth / 2, Y = nHeight * 0.64000000},
        Nice    = {X = nWidth / 2, Y = nHeight * 0.64444444},
        Nasty   = {X = nWidth / 2, Y = nHeight * 0.64000000},
        Panic   = {X = nWidth / 2, Y = nHeight * 0.64444444},
        Startle = {X = nWidth / 2, Y = nHeight * 0.64000000},
        Prowl   = {X = nWidth / 2, Y = nHeight * 0.64000000},
        Scrounge = {X = nWidth / 2, Y = nHeight * 0.64000000},
        Prep    = {X = nWidth / 2, Y = nHeight * 0.59700000},
        Guard   = {X = nWidth / 2, Y = nHeight * 0.62000000},
        Scavenge = {X = nWidth / 2, Y = nHeight * 0.63400000},
    };

    local sNameStyle    = sType.."Name";
    local pImages       = _pCardSet.."/Images";
    local pComponents   = pImages.."/Components";
    local pFrame        = pComponents.."/Frame "..sType..".png";
    local pArt          = pImages..'/'..sType..'/'.._tRow.Name..".png";

    local tBounds       = tArtBounds[sType];

    --draw the art
    Forge.DrawImageCropped(pArt, tBounds.X + tBounds.Width / 2, tBounds.Y + tBounds.Height / 2,
        tBounds.Width, tBounds.Height);

    --draw the frame
    Forge.DrawImage(pFrame, 0, 0, nWidth, nHeight);

    --stamp Wits into the top-center metal plate on Bun and Dog cards
    if (sType == "Bun" or sType == "Dog") then
        local sWits = tRow.Wits or "";
        local _, nWitsHeight = STYLE["WITS"..sType:upper()].Prep(D, sWits);
        local nWitsY = math.max(nHeight * 0.02400000, nHeight * 0.02100000 + nWitsHeight / 2);
        Forge.DrawText("Wits"..sType, nWidth / 2, nWitsY, sWits, true, true);
    end

    --select the inherited Bun name color by sex
    if (sType == "Bun" and (tRow.Sex == "M" or tRow.Sex == "F")) then
        sNameStyle = "BUNNAME_"..tRow.Sex;
    end

    --draw the card name
    local tNamePosition = tNamePositions[sType];
    Forge.DrawText(sNameStyle, tNamePosition.X, tNamePosition.Y, tRow.Name:gsub("-[qQ]", '?'), true, true);

    --keep the character type on its bar; center traits on the first line below it
    local tTypePosition = tTypePositions[sType];
    local nCharacterTextTop;
    if (sType == "Bun" or sType == "Dog") then
        local sTypeText      = sType:upper();
        local nTypeWidth, nTypeHeight, nTypeMinX = STYLE["TYPE"].Prep(D, sTypeText);
        Forge.DrawText("TYPE", tTypePosition.X - nTypeWidth - nTypeMinX, tTypePosition.Y, sTypeText, false, true);

        STYLE["INFORMATION"].Prep(D, tRow.Traits or "");
        local tTags         = {};
        for sTag in (tRow.Traits or ""):gmatch("[^,]+") do
            local sText = sTag:match("^%s*(.-)%s*$");
            local sName = sText:gsub("%s*%(%d+%)$", "");
            tTags[#tTags + 1] = {Text = sText, Name = sName:gsub("^%-", ""), Negative = sName:sub(1, 1) == "-"};
        end
        table.sort(tTags, function(tLeft, tRight)
            if (tLeft.Negative ~= tRight.Negative) then
                return not tLeft.Negative;
            end
            return tLeft.Name < tRight.Name;
        end);
        if (#tTags > 0) then
            local nTagWidth      = 0;
            local nTagHeight     = 0;
            local nSeparatorWidth = D.GetTextWidth(", ");
            for _, tTag in ipairs(tTags) do
                tTag.Width = D.GetTextWidth(tTag.Text);
                nTagWidth = nTagWidth + tTag.Width;
                nTagHeight = math.max(nTagHeight, D.GetTextHeight(tTag.Text));
            end
            nTagWidth = nTagWidth + (#tTags - 1) * nSeparatorWidth;
            local nTagScale = math.min(1, nWidth * 0.80000000 / math.max(1, nTagWidth));
            local nTagX = (nWidth - nTagWidth * nTagScale) / 2;
            local nTagY = nHeight * (sType == "Bun" and 0.68444444 or 0.67555556);
            D.WithScale(nTagX, nTagY, nTagScale, function()
                local nX = 0;
                for nIndex, tTag in ipairs(tTags) do
                    if (nIndex > 1) then
                        Forge.DrawText("INFORMATION", nX, 0, ", ", false, false);
                        nX = nX + nSeparatorWidth;
                    end
                    D.DrawText(nX, 0, tTag.Text, CFG.Trait[sType][tTag.Name].Color);
                    nX = nX + tTag.Width;
                end
            end);
            nCharacterTextTop = nTagY + nTagHeight * nTagScale + nHeight * 0.00888889;
        end
    else
        Forge.DrawText("TYPE", tTypePosition.X, tTypePosition.Y, sType:upper(), true, true);
    end

    if (sType == "Lure" and type(tRow.Description) == "table" and tRow.Description.Carrot) then
        local tLure = tRow.Description;
        local nLeft = nWidth * 0.22;
        local nTop = nHeight * 0.68;
        for nIndex, sLine in ipairs(tLure) do
            Forge.DrawStyledTextFit("INFORMATION", nLeft, nTop + (nIndex - 1) * nHeight * 0.04,
                sLine, nWidth * 0.50, {"Shrink"});
        end

        local nPaidY = nHeight * 0.81;
        local _, _, _, nPaidHeight = Forge.DrawStyledTextFit("INFORMATION", nLeft, nPaidY,
            tLure.PaidCompel, nWidth * 0.68, {"Shrink"});

        --The standalone prize is larger; payment stays aligned with its rule line.
        local tBadges = {
            {Symbol = tLure.Carrot, Count = tLure.CarrotCount, X = nWidth * 0.81, Y = nHeight * 0.715, Size = nWidth * 0.075},
            {Symbol = tLure.Cost, Count = tLure.CostCount, X = nWidth * 0.14, Y = nPaidY + nPaidHeight / 2, Size = nWidth * 0.045},
        };
        for _, tBadge in ipairs(tBadges) do
            local nSymbolSize = tBadge.Size;
            Forge.DrawImage("Symbols/"..tBadge.Symbol..".png",
                tBadge.X - nSymbolSize, tBadge.Y - nSymbolSize / 2, nSymbolSize, nSymbolSize);
            local sCount = tostring(tBadge.Count);
            local _, nCountHeight = STYLE["TOKENVALUE"].Prep(D, sCount);
            D.WithScale(tBadge.X + nSymbolSize * 0.51, tBadge.Y, nSymbolSize / math.max(1, nCountHeight), function()
                Forge.DrawText("TOKENVALUE", 0, 0, sCount, true, true);
            end);
        end
        Forge.DrawStyledTextFit("INFORMATION", nLeft, nHeight * 0.87,
            "Reward: "..tLure.Reward, nWidth * 0.68, {"Shrink"});
        nCharacterTextTop = nHeight * 0.92;
    elseif (sType == "Scrounge" and type(tRow.Description) == "table") then
        for nIndex, sLine in ipairs(tRow.Description) do
            Forge.DrawStyledTextFit("INFORMATION", nWidth * 0.10, nHeight * (0.70 + (nIndex - 1) * 0.045),
                sLine, nWidth * 0.80, {"Shrink"});
        end
        nCharacterTextTop = nHeight * (0.72 + #tRow.Description * 0.045);
    elseif type(_tRow.Description) == "table" then

        for k, v in ipairs(_tRow.Description) do
            local nDescriptionY = nHeight * (800 + k * 30) / 1125;
            if (nCharacterTextTop) then
                local _, nDescriptionHeight = STYLE["TYPE"].Prep(D, v);
                nDescriptionY = math.max(nDescriptionY, nCharacterTextTop + nDescriptionHeight / 2);
                nCharacterTextTop = nDescriptionY + nDescriptionHeight / 2 + nHeight * 0.00888889;
            end
            Forge.DrawText("TYPE", nWidth / 2, nDescriptionY, v, true, true);
        end
    end



    --wrap each flavor paragraph inside the lower panel, preserving explicit line breaks
    local sFlavor = tRow.Flavor or "";
    if (sFlavor ~= "") then
        local tModes = {"Wrap"};
        for sBreak in sFlavor:gsub("\r\n", "\n"):gsub("\r", "\n"):gmatch("\n") do
            tModes[#tModes + 1] = "Wrap";
        end
        local nFlavorY = math.max(nHeight * 0.74000000, nCharacterTextTop or 0);
        Forge.DrawStyledTextFit("FLAVOR", nWidth * 0.10000000, nFlavorY,
            sFlavor, nWidth * 0.80000000, tModes);
    end
end

--Source size and unused edge pixels (left, top, right, bottom).
--Guard's straight rails set the width; the two badges overhang them.
local tFrameBounds = {
    Almanac       = {825, 1125, 4, 4, 3, 3},
    Guard         = {1197, 1315, 120, 0, 120, 7},
    Interval      = {1049, 1500, 3, 3, 2, 7},
    Nasty         = {825, 1125, 0, 1, 0, 1},
    Panic         = {825, 1125, 8, 2, 7, 1},
    Prep          = {825, 1125, 6, 6, 6, 7},
    Prowl         = {825, 1125, 5, 0, 3, 0},
    Scavenge      = {1074, 1464, 8, 1, 6, 8},
    Startle       = {825, 1125, 0, 1, 0, 0},
    ["Trait Bun"] = {825, 1125, 30, 41, 36, 50},
    ["Trait Dog"] = {1074, 1464, 3, 4, 5, 4},
};

--Place the visible frame halfway between the poker trim and safe lines.
return function(sObject, D, hDC)
    Forge.DrawRectangle(0, 0, _nCardWidth, _nCardHeight, 0x291C16FF);
    local nInsetX = _nCardWidth * 56.5 / 825;
    local nInsetY = _nCardHeight * 56.25 / 1125;
    local nWidth  = _nCardWidth - 2 * nInsetX;
    local nHeight = _nCardHeight - 2 * nInsetY;
    local nScale  = nWidth / _nCardWidth;
    local tFrame  = tFrameBounds[_tRow.Type];
    if (tFrame) then
        local nSourceW, nSourceH, nLeft, nTop, nRight, nBottom = table.unpack(tFrame);
        local nScaleX = nWidth / (nSourceW - nLeft - nRight);
        local nScaleY = nHeight / (nSourceH - nTop - nBottom);
        if (_tRow.Type == "Interval") then
            local nFit = math.min(nScaleX, nScaleY);
            nInsetX = (_nCardWidth - (nSourceW - nLeft - nRight) * nFit) / 2;
            nInsetY = (_nCardHeight - (nSourceH - nTop - nBottom) * nFit) / 2;
            nScaleX, nScaleY = nFit, nFit;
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
