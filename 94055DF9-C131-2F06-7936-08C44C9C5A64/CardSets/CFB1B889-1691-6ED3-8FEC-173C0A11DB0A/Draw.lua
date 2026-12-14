--[[!
@fqxn Run Bun!.Bun.Draw
@desc Draws the Bun character portrait, frame, Wits, traits and text.
]]
local function drawCard(sObject, D, hDC, nWidth, nHeight)
    local tRow          = _tRow;
    local sType         = "Bun";

    --artwork bounds scaled to the current card dimensions
    local tBounds       = {X = nWidth * 0.05333333, Y = nHeight * 0.16355556, Width = nWidth * 0.89333333, Height = nHeight * 0.43822222}
    local tNamePosition = {X = nWidth / 2, Y = (nHeight / 2) * 0.215}
    local tTypePosition = {X = nWidth * 0.90000000, Y = nHeight * 0.64444444}

    local sNameStyle    = sType.."Name";
    local pImages       = _pCardSet.."/Images";
    local pComponents   = pImages.."/Components";
    local pFrame        = pComponents.."/Frame "..sType..".png";
    local pArt          = pImages..'/'..sType..'/'.._tRow.Name..".png";

    --draw the art
    Forge.DrawImageCropped(pArt, tBounds.X + tBounds.Width / 2, tBounds.Y + tBounds.Height / 2,
        tBounds.Width, tBounds.Height);

    --draw the frame
    Forge.DrawImage(pFrame, 0, 0, nWidth, nHeight);

    --stamp Wits into the top-center metal plate on Bun and Dog cards
    local sWits = tRow.Wits or "";
    local _, nWitsHeight = STYLE["WITS"..sType:upper()].Prep(D, sWits);
    local nWitsY = math.max(nHeight * 0.02400000, nHeight * 0.02100000 + nWitsHeight / 2);
    Forge.DrawText("Wits"..sType, nWidth / 2, nWitsY, sWits, true, true);

    --select the inherited Bun name color by sex
    if ((tRow.Sex == "M" or tRow.Sex == "F")) then
        sNameStyle = "BUNNAME_"..tRow.Sex;
    end

    --draw the card name
    Forge.DrawText(sNameStyle, tNamePosition.X, tNamePosition.Y, tRow.Name:gsub("-[qQ]", '?'), true, true);

    --keep the character type on its bar; center traits on the first line below it
    local nCharacterTextTop;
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
        local nTagY = nHeight * (0.68444444);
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

    if (type(_tRow.Description) == "table") then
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

--Place the visible frame 12 pixels inside the Poker cut at 825 x 1125.
return function(sObject, D, hDC)
    local nInsetX = _nCardWidth * 49.5 / 825;
    local nInsetY = _nCardHeight * 49.5 / 1125;
    local nWidth  = _nCardWidth - 2 * nInsetX;
    local nHeight = _nCardHeight - 2 * nInsetY;
    local nScale  = nWidth / _nCardWidth;
    D.WithScale(nInsetX, nInsetY, nScale, function()
        drawCard(sObject, D, hDC, nWidth / nScale, nHeight / nScale);
    end);
end
