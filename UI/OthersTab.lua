EasyReminders.UI = EasyReminders.UI or {}
EasyReminders.UI.OthersTab = EasyReminders.UI.OthersTab or {}

local OthersTab = EasyReminders.UI.OthersTab

local L = _G.LibStub("AceLocale-3.0"):GetLocale("EasyReminders")


-- function that draws the widgets for the first tab
function OthersTab:Create(mainFrame, container)

  local titleContainer = EasyReminders.AceGUI:Create("SimpleGroup")
  titleContainer:SetFullWidth(true)
  titleContainer:SetLayout("Flow")  
  container:AddChild(titleContainer) 

  local seperator1 = EasyReminders.AceGUI:Create("Heading")
  seperator1:SetText(L["Mythic+"])
  seperator1:SetFullWidth(true)
  titleContainer:AddChild(seperator1)

  local rerollKey = EasyReminders.AceGUI:Create("CheckBox")
  rerollKey:SetValue(EasyReminders.charDB.rerollKey)
  rerollKey:SetType("checkbox")
  rerollKey:SetLabel(L["Reminder to Reroll Key on Mythic+ Dungeon Completion"])
  rerollKey:SetCallback("OnValueChanged", function(_,_,value)
    EasyReminders.charDB.rerollKey = value
  end)
  rerollKey:SetFullWidth(true)
  titleContainer:AddChild(rerollKey)

  local seperator2 = EasyReminders.AceGUI:Create("Heading")
  seperator2:SetText(L["Specialization Reminders"])
  seperator2:SetFullWidth(true)
  titleContainer:AddChild(seperator2)

  local numSpecs = _G.GetNumSpecializations()
  local specList = {}
  for i = 1, numSpecs do 
    local _, specName = _G.GetSpecializationInfo(i)
    specList[specName] = specName
  end

  local locations = {
    [1] = L["Outside"],
    [2] = L["Delve"],
    [3] = L["Dungeon"],
    [4] = L["Raid"],
    [5] = L["PvP"],
  }

  for i = 1, #locations do 
    local specLabel = EasyReminders.AceGUI:Create("Label")
    specLabel:SetText(locations[i])
    specLabel:SetWidth(440)
    titleContainer:AddChild(specLabel)

     local specDropdown = EasyReminders.AceGUI:Create("Dropdown")
      specDropdown:SetWidth(150)
      specDropdown:SetList(specList)
      specDropdown:SetMultiselect(true)
      for key, value in pairs(specList) do 
        EasyReminders.charDB.specs[key] = EasyReminders.charDB.specs[key] or {}
        EasyReminders.charDB.specs[key].locations = EasyReminders.charDB.specs[key].locations or {}
        specDropdown:SetItemValue(value, EasyReminders.charDB.specs[key].locations[locations[i]] or false)
      end
      titleContainer:AddChild(specDropdown)
      specDropdown:SetCallback("OnValueChanged", function(_,_,key, checked)
        EasyReminders.charDB.specs[key].locations[locations[i]] = checked
      end)
  end

end










