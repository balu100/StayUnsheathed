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
print("State tests passed")
