local frame, mounted, combat, sheath, aura, toggles, muted = {}, false, false, 1, nil, 0, 0
function CreateFrame() return frame end
function frame:RegisterEvent() end
function frame:SetScript(_, cb) self.cb = cb end
SlashCmdList = {}
function UnitClass() return "Warrior", "WARRIOR", 1 end
local count = 2
C_SpecializationInfo = {
  GetNumSpecializationsForClassID=function() return count end,
  GetSpecialization=function() return 1 end,
  GetSpecializationInfo=function(i) return i+100, "Spec"..i, "", i end,
}
function GetSheathState() return sheath end
function IsMounted() return mounted end
function InCombatLockdown() return combat end
function IsResting() return false end
function UnitInVehicle() return false end
function IsSwimming() return false end
function GetUnitSpeed() return 0 end
function ToggleSheath() toggles=toggles+1; sheath=2 end
function MuteSoundFile() muted=muted+1 end
function UnmuteSoundFile() muted=muted-1 end
function issecretvalue(v) return v=="secret" end
C_UnitAuras = {GetAuraDataByIndex=function(_, i) if i==1 then return aura end end}
C_Timer = {NewTicker=function() return {Cancel=function() end} end}
assert(loadfile("StayUnsheathed.lua"))("StayUnsheathed")
frame.cb(frame,"ADDON_LOADED","StayUnsheathed")
frame.cb(frame,"PLAYER_LOGIN")
assert(toggles==1 and muted==0)
sheath=1; mounted=true
frame.cb(frame,"UNIT_AURA","player")
assert(toggles==1)
mounted=false; combat=true
frame.cb(frame,"UNIT_AURA","player")
assert(toggles==1)
combat=false; aura={spellId="secret"}
frame.cb(frame,"UNIT_AURA","player")
assert(toggles==1)
aura={spellId=196768}
frame.cb(frame,"UNIT_AURA","player")
assert(toggles==1)
aura=nil
frame.cb(frame,"UNIT_AURA","player")
assert(toggles==2)
SlashCmdList.STAYUNSHEATHED("togglespec")
count=3
frame.cb(frame,"PLAYER_SPECIALIZATION_CHANGED","player")
assert(StayUnsheathedDB.Specs[1].specEnabled==false and #StayUnsheathedDB.Specs==3)
SlashCmdList.STAYUNSHEATHED("togglemute")
assert(muted==4)
SlashCmdList.STAYUNSHEATHED("disable")
assert(muted==0)
-- Exercise the public login, spec-change and slash entry points on upgrade.
local function reloadSaved(saved)
  StayUnsheathedDB = saved
  sheath, toggles, muted = 1, 0, 0
  assert(loadfile("StayUnsheathed.lua"))("StayUnsheathed")
  frame.cb(frame,"ADDON_LOADED","StayUnsheathed")
  frame.cb(frame,"PLAYER_LOGIN")
end

local function testSpecIDs()
  count=2
  local ids={101,102}
  C_SpecializationInfo.GetSpecializationInfo=function(i)
    return ids[i], "Spec"..i, "", i
  end
  reloadSaved({Specs={{specID=101,specEnabled=false},{specID=102,specEnabled=true}}})
  local saved=StayUnsheathedDB.Specs
  for _, invalid in ipairs({0, false, 102}) do
    ids[1]=invalid or nil -- default zero, absent, or repeated ID
    frame.cb(frame,"PLAYER_SPECIALIZATION_CHANGED","player")
    assert(StayUnsheathedDB.Specs==saved and not saved[1].specEnabled and toggles==0,
      "incomplete specialization data overwrote saved preferences")
  end
  SlashCmdList.STAYUNSHEATHED("togglespec")
  assert(not saved[1].specEnabled)
  ids[1],ids[2]=102,101
  frame.cb(frame,"UNIT_AURA","player") -- recover without a second spec-change event
  assert(StayUnsheathedDB.Specs[2].specID==101 and not StayUnsheathedDB.Specs[2].specEnabled)
  assert(StayUnsheathedDB.Specs[1].specEnabled and toggles==1)
end

local function testLegacyDB()
  local name="Tester"
  function UnitNameUnmodified() return name end
  function GetRealmName() return "Realm Name" end
  local char={["Tester - Realm Name"]={EnabledState=false},["Other - Realm Name"]={EnabledState=true}}
  reloadSaved({char=char})
  assert(toggles==0, "AceDB character's disabled setting was ignored")
  SlashCmdList.STAYUNSHEATHED("enable")
  assert(char["Tester - Realm Name"].EnabledState and char.EnabledState==nil)
  assert(char["Other - Realm Name"].Specs==nil)
  name=nil
  char["Tester - Realm Name"].EnabledState=false
  StayUnsheathedDB={char=char}
  assert(loadfile("StayUnsheathed.lua"))("StayUnsheathed")
  frame.cb(frame,"ADDON_LOADED","StayUnsheathed")
  frame.cb(frame,"PLAYER_ENTERING_WORLD")
  assert(char.EnabledState==nil)
  name="Tester"; sheath=1; toggles=0
  frame.cb(frame,"PLAYER_LOGIN")
  assert(toggles==0 and char.EnabledState==nil)
  -- If an earlier standalone build has already written flat settings, keep
  -- those in force instead of restoring stale AceDB values after an upgrade.
  local flat={EnabledState=false,["Tester - Realm Name"]={EnabledState=true}}
  reloadSaved({char=flat})
  assert(toggles==0)
  SlashCmdList.STAYUNSHEATHED("togglecity")
  assert(flat.CityUnsheathed==false and flat["Tester - Realm Name"].CityUnsheathed==nil)
end

local okSpec, errSpec=pcall(testSpecIDs)
local okLegacy, errLegacy=pcall(testLegacyDB)
assert(okSpec and okLegacy, tostring(errSpec).."; "..tostring(errLegacy))
print("State tests passed")
