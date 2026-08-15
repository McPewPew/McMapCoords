--player coords
local playerCoordsText = WorldMapFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
playerCoordsText:SetPoint("TOPLEFT", WorldMapFrame, "TOPLEFT", 20, -20)

--mouse coords
local mouseCoordsText = WorldMapFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
mouseCoordsText:SetPoint("TOPLEFT", playerCoordsText, "BOTTOMLEFT", 0, -5)


local frame = CreateFrame("Frame")
local elapsed = 0

--frame 
frame:SetScript("OnUpdate", function()
    elapsed = elapsed + arg1
    
	--update mouse postion every 100ms
    if elapsed > 0.1 then
        elapsed = 0
    
    if WorldMapFrame:IsVisible() then
        --calculate player coords
        --SetMapToCurrentZone()
        local playerX, playerY = GetPlayerMapPosition("player")
        
        if playerX and playerY and (playerX > 0 or playerY > 0) then
            playerCoordsText:SetText(string.format("Player: %.1f, %.1f", playerX * 100, playerY * 100))
        else
            playerCoordsText:SetText("Player: --, --")
        end
        
        --mouse screen position
        local cursorX, cursorY = GetCursorPosition()
        
        --find the extents of WorldMapButton - the frame the map image is on
        local buttonScale = WorldMapButton:GetEffectiveScale()
        local buttonLeft = WorldMapButton:GetLeft()
        local buttonTop = WorldMapButton:GetTop()
        local buttonWidth = WorldMapButton:GetWidth()
        local buttonHeight = WorldMapButton:GetHeight()
            
        if buttonScale and buttonLeft and buttonTop and buttonWidth and buttonHeight and cursorX and cursorY then
            --remap mouse coords to WorldMapButton position
            local mx = ((cursorX / buttonScale) - buttonLeft) / buttonWidth
            local my = (buttonTop - (cursorY / buttonScale)) / buttonHeight
            
            --out of bounds check
            if mx >= 0 and mx <= 1 and my >= 0 and my <= 1 then
                mouseCoordsText:SetText(string.format("Mouse: %.1f, %.1f", mx * 100, my * 100))
            else
                mouseCoordsText:SetText("Mouse: Off Map")
                end
            else
                mouseCoordsText:SetText("Mouse: --, --")
            end
        else
            playerCoordsText:SetText("")
            mouseCoordsText:SetText("")
        end
    end
end)