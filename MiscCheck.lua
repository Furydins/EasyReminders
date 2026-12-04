EasyReminders.MiscCheck = EasyReminders.MiscCheck or {}

local MiscCheck = EasyReminders.MiscCheck

local frame

local previousLocation = nil

function MiscCheck:CheckReroll()
  if EasyReminders.charDB.rerollKey and EasyReminders.RETAIL then
    local keyLevel =  C_MythicPlus.GetOwnedKeystoneLevel()
    local keyMap = C_MythicPlus.GetOwnedKeystoneMapID()
    local info = C_ChallengeMode.GetChallengeCompletionInfo()

   if info and info.mapChallengeModeID and info.mapChallengeModeID ~= 0  then
        if keyLevel and keyLevel <= info.level and info.onTime then
            MiscCheck:ShowPopup(L["Reroll Key Reminder"], L["You have completed a Mythic+ dungeon. Remember to reroll your key!"])
        end
   end
  end

end

function MiscCheck:CheckSpecialization(supressPopup)
  if EasyReminders.RETAIL then
    EasyReminders:Print("Checking Specialization")
    local _, instanceType, difficultyID, _, _, _, _, _, _, mapID = _G.GetInstanceInfo()
    local _, _, isHeroic, isChallengeMode, displayHeroic, displayMythic, _, isLFR, _, _ = _G.GetDifficultyInfo(difficultyID)

    local location = L["Outside"]
    -- Raid?
    if "raid" == instanceType then
      if EasyReminders.globalDB.minimumRaidDifficulty == "LFR" then
        location = L["Raid"]
      elseif EasyReminders.globalDB.minimumRaidDifficulty == "NORMAL" and not (isLFR or difficultyID == 250) then -- 250 is World Difficulty
        location = L["Raid"]
      elseif EasyReminders.globalDB.minimumRaidDifficulty == "HEROIC" and (displayHeroic or displayMythic) then
        location = L["Raid"]
      elseif EasyReminders.globalDB.minimumRaidDifficulty == "MYTHIC" and (displayMythic) then
        location = L["Raid"]
      end
      if C_Loot.IsLegacyLootModeEnabled() and EasyReminders.globalDB.ignoreLegacyRaids then
        location = L["Outside"]
      end
      if difficultyID == 236 or difficultyID == 241 then -- World Difficulty
        location = L["Outside"]
      end
    elseif "party" == instanceType then
      if EasyReminders.globalDB.minimumDungeonDifficulty == "NORMAL" then
        location = L["Dungeon"]
      elseif EasyReminders.globalDB.minimumDungeonDifficulty == "HEROIC" and (displayHeroic or displayMythic) then
        location = L["Dungeon"]
      elseif EasyReminders.globalDB.minimumDungeonDifficulty == "MYTHIC" and (displayMythic) then
        location = L["Dungeon"]
      elseif EasyReminders.globalDB.minimumDungeonDifficulty == "MYTHIC_SEASONAL" and displayMythic and EasyReminders.TrackingUtils:IsDungeonInSeason() then
        location = L["Dungeon"]
      end 
      if C_Loot.IsLegacyLootModeEnabled() and EasyReminders.globalDB.ignoreLegacyDungeons and (not displayMythic or not EasyReminders.TrackingUtils:IsDungeonInSeason()) then
        location = L["Outside"]
      end
    elseif "pvp" == instanceType then
      location = L["PvP"]
    elseif "scenario" == instanceType and (difficultyID == 208 or mapID == 3150 or mapID == 3170) then -- TODO: remove ritual site tarcking once no longer relevant
      location = L["Delve"]
    else
      location = L["Outside"]
    end

    EasyReminders:Print("instanceType: " .. instanceType .. " difficultyID: " .. difficultyID .. " mapID: " .. (mapID or "nil") .. " isHeroic: " .. tostring(isHeroic) .. " isChallengeMode: " .. tostring(isChallengeMode) .. " displayHeroic: " .. tostring(displayHeroic) .. " displayMythic: " .. tostring(displayMythic) .. " isLFR: " .. tostring(isLFR))
    EasyReminders:Print("Location: " .. location .. " Previous Location: " .. (previousLocation or "nil"))

    local specID = _G.GetSpecialization()
    local _, specName = _G.GetSpecializationInfo(specID)

    EasyReminders.charDB.locations[location] = EasyReminders.charDB.locations[location] or {}
    EasyReminders.charDB.locations[location].spec = EasyReminders.charDB.locations[location].spec or L["None"]
    
    local preferredSpec = EasyReminders.charDB.locations[location].spec

    -- 241
    if (not supressPopup) and location ~= previousLocation and preferredSpec ~= L["None"] and preferredSpec ~= specName then
      local specReminderMessage = string.format(L["You are currently in the %s specialization, but you prefer %s"], specName, preferredSpec)
      MiscCheck:ShowPopup(L["Specialization Reminder"], specReminderMessage)
    end

    previousLocation = location

  end
end


function MiscCheck:ShowPopup(title, message)
  if not frame then
    frame = EasyReminders.AceGUI:Create("Window")
    frame:SetTitle(title)
    frame:SetWidth(480)
    frame:SetHeight(90)
    frame:SetLayout("List")
    frame:EnableResize(false)
    frame.frame:SetFrameStrata("MEDIUM")
    if not EasyReminders.globalDB.miscLocation then
      frame:SetPoint("TOP", _G.UIParent, "CENTER", -38, 300)
    else
      frame:SetPoint(EasyReminders.globalDB.miscLocation[1], 
              _G.UIParent, EasyReminders.globalDB.miscLocation[3], EasyReminders.globalDB.miscLocation[4], 
              EasyReminders.globalDB.miscLocation[5])
    end
    frame.frame:SetMovable(true)
    MiscCheck:StorePositon()
    frame.frame:Hide()

    --- drag suport

    frame.frame:SetScript("OnMouseDown", function(this, button)
      if button == "LeftButton" and not EasyReminders.globalDB.lock then
          this:StartMoving()
      end
    end)
    frame.frame:SetScript("OnMouseUp", function(this, button)
      if button == "LeftButton" then
          this:StopMovingOrSizing()
          MiscCheck:StorePositon()
      end
    end)

  end

  frame:ReleaseChildren()
  local group = EasyReminders.AceGUI:Create("SimpleGroup")
  group:SetLayout("flow")
  group:SetFullWidth(true)
  frame:AddChild(group)
  
  local reminderText = EasyReminders.AceGUI:Create("Label")
  reminderText:SetText(message)
  reminderText:SetFont(EasyReminders.Font, 12, "")
  reminderText:SetFullWidth(true)
  group:AddChild(reminderText)


  local dismissButton = EasyReminders.AceGUI:Create("Button")
  dismissButton:SetText(L["Dismiss"])
  dismissButton:SetFullWidth(true)
  group:AddChild(dismissButton)
  dismissButton:SetCallback("OnClick", function(widget)
      frame:Hide()
  end)
  frame:Show()

  return frame
end

function MiscCheck:StorePositon()
  if EasyReminders.globalDB.miscLocation == nil then
      EasyReminders.globalDB.miscLocation = {}
  end
  point, relativeTo, relativePoint, offsetX, offsetY = frame:GetPoint()
  EasyReminders.globalDB.miscLocation[1] = point
  EasyReminders.globalDB.miscLocation[3] = relativePoint
  EasyReminders.globalDB.miscLocation[4] = offsetX
  EasyReminders.globalDB.miscLocation[5] = offsetY
end

function EasyReminders.MiscCheck:SimulateSuccessfulMythicPlusCompletion()
  MiscCheck:ShowPopup(L["Reroll Key Reminder"], L["You have completed a Mythic+ dungeon. Remember to reroll your key!"])
end

function EasyReminders.MiscCheck:GetFramePosition()
  return frame:GetPoint()
end

