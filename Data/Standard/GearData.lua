EasyReminders.Data = EasyReminders.Data or {}

EasyReminders.Data.GearSlots = {

    -- gear slots for checking missing enchants/gems

    [1] = {["slotID"] = 1, ["slotName"] = _G.HEADSLOT, ["slotNameID"] = "HEADSLOT", ["enchantable"] = true, ["gemable"] = true},
    [2] = {["slotID"] = 2, ["slotName"] = _G.NECKSLOT, ["slotNameID"] = "NECKSLOT", ["gemable"] = true},
    [3] = {["slotID"] = 3, ["slotName"] = _G.SHOULDERSLOT, ["slotNameID"] = "SHOULDERSLOT", ["enchantable"] = true},
    [4] = {["slotID"] = 4, ["slotName"] = _G.SHIRTSLOT, ["slotNameID"] = "SHIRTSLOT"},
    [5] = {["slotID"] = 5, ["slotName"] = _G.CHESTSLOT, ["slotNameID"] = "CHESTSLOT", ["enchantable"] = true},
    [6] = {["slotID"] = 6, ["slotName"] = _G.WAISTSLOT, ["slotNameID"] = "WAISTSLOT", ["gemable"] = true},
    [7] = {["slotID"] = 7, ["slotName"] = _G.LEGSSLOT, ["slotNameID"] = "LEGSSLOT", ["enchantable"] = true, },
    [8] = {["slotID"] = 8, ["slotName"] = _G.FEETSLOT, ["slotNameID"] = "FEETSLOT", ["enchantable"] = true, },
    [9] = {["slotID"] = 9, ["slotName"] = _G.WRISTSLOT, ["slotNameID"] = "WRISTSLOT", ["gemable"] = true},
    [10] = {["slotID"] = 10, ["slotName"] = _G.HANDSSLOT, ["slotNameID"] = "HANDSSLOT", ["enchantable"] = true},
    [11] = {["slotID"] = 11, ["slotName"] = _G.FINGER0SLOT, ["slotNameID"] = "FINGER0SLOT", ["enchantable"] = true, ["gemable"] = true},
    [12] = {["slotID"] = 12, ["slotName"] = _G.FINGER1SLOT, ["slotNameID"] = "FINGER1SLOT", ["enchantable"] = true, ["gemable"] = true},
    [13] = {["slotID"] = 13, ["slotName"] = _G.TRINKET0SLOT, ["slotNameID"] = "TRINKET0SLOT"},
    [14] = {["slotID"] = 14, ["slotName"] = _G.TRINKET1SLOT, ["slotNameID"] = "TRINKET1SLOT"},
    [15] = {["slotID"] = 15, ["slotName"] = _G.BACKSLOT, ["slotNameID"] = "BACKSLOT", ["enchantable"] = true},
    [16] = {["slotID"] = 16, ["slotName"] = _G.MAINHANDSLOT, ["slotNameID"] = "MAINHANDSLOT", ["enchantable"] = true},
    [17] = {["slotID"] = 17, ["slotName"] = _G.SECONDARYHANDSLOT, ["slotNameID"] = "SECONDARYHANDSLOT"},
    [18] = {["slotID"] = 20, ["slotName"] = _G.PROF0TOOLSLOT, ["slotNameID"] = "PROF0TOOLSLOT", ["enchantable"] = true, isProfession = true},
    [19] = {["slotID"] = 23, ["slotName"] = _G.PROF1TOOLSLOT, ["slotNameID"] = "PROF1TOOLSLOT", ["enchantable"] = true, isProfession = true},
    [20] = {["slotID"] = 28, ["slotName"] = _G.FISHINGTOOLSLOT, ["slotNameID"] = "FISHINGTOOLSLOT", ["enchantable"] = true, isProfession = true},
}

EasyReminders.Data.GearConsumables = {

    [237369] = {["itemID"] = 237369, ["slotID"] = 16, ["buffIDs"] = {7907, 7908}, ["otherIds"] = {237367}}, --  Refulgent Wheighstone
    [237370] = {["itemID"] = 237370, ["slotID"] = 16, ["buffIDs"] = {7905, 7906}, ["otherIds"] = {237371}}, --  Refulgent Whetstone
    [243734] = {["itemID"] = 243734, ["slotID"] = 16, ["buffIDs"] = {8051, 8052}, ["otherIds"] = {243733}}, -- Thalassian Phoenix Oil
    [243738] = {["itemID"] = 243738, ["slotID"] = 16, ["buffIDs"] = {8055, 8056}, ["otherIds"] = {243737}}, -- Smugglers Enchanted Edge
    [243736] = {["itemID"] = 243736, ["slotID"] = 16, ["buffIDs"] = {8053, 8054}, ["otherIds"] = {243735}}, -- Oil of Dawn

}

EasyReminders.Data.ProfessionEquipmentConsumables = {
    [237369] = {["itemID"] = 237369, ["slotIDs"] = {20, 23}, ["buffIDs"] = {7907, 7908}, ["otherIds"] = {237367}}, --  Refulgent Wheighstone
}

EasyReminders.Data.ClassEnchants = {
    [33757] = {["buffID"] = 5401, ["spellID"] = 33757, ["slotIDs"] = { 16 }, ["class"] = "SHAMAN"},
    [318038] =  {["buffID"] = 5400, ["spellID"] = 318038, ["slotIDs"] = { 17 }, ["class"] = "SHAMAN"},
}

EasyReminders.Data.GearSlotsNames = {
    [16] = L["Main Hand"],
    [17] = L["Off Hand"],
}