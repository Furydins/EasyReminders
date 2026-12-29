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
  seperator2:SetText(L["Specialization Reminder"])
  seperator2:SetFullWidth(true)
  titleContainer:AddChild(seperator2)

  local numSpecs = _G.GetNumSpecializations()
  local specList = {}
  local specOrder = {}
  specList[L["None"]] = L["None"]
  table.insert(specOrder, L["None"])
  for i = 1, numSpecs do 
    local _, specName = _G.GetSpecializationInfo(i)
    specList[specName] = specName
    table.insert(specOrder, specName)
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
      specDropdown:SetList(specList, specOrder)
      EasyReminders.charDB.locations[locations[i]] = EasyReminders.charDB.locations[locations[i]] or {}
      EasyReminders.charDB.locations[locations[i]].spec = EasyReminders.charDB.locations[locations[i]].spec or L["None"]
      specDropdown:SetValue(EasyReminders.charDB.locations[locations[i]].spec)
      titleContainer:AddChild(specDropdown)
      specDropdown:SetCallback("OnValueChanged", function(_,_,key, checked)
        EasyReminders.charDB.locations[locations[i]].spec = key
      end)
  end

end










