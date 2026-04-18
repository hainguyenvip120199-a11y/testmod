-- ============================================
-- MOD: Clothes Changer v2.0
-- Load từ: _LoadMod("http://your-server.com/mod.lua")
-- ============================================

local ModClothesChanger = {}

-- Danh sách đồ
local CLOTHES = {
  {id=5001, name="Áo mặc định"},
  {id=5002, name="Suit"},
  {id=5003, name="Quần"},
  {id=5004, name="Mũ"},
  {id=5005, name="Giày"},
  {id=5006, name="Tóc"},
}

function ModClothesChanger:GetAvatar()
  local pc = Client and Client.GetOwner()
  return pc and pc:getAvatarComponent2()
end

function ModClothesChanger:Change(resID, colorID, patternID)
  local av = self:GetAvatar()
  if not av then print("[MOD] No avatar") return end
  
  local custom = nil
  if colorID or patternID then
    custom = require("client.slua.logic.avatar.AvatarData").CreateAvatarCustom(resID, colorID or 0, patternID or 0)
  end
  
  local ok = av:PutOnCustomEquipmentByID(resID, custom)
  print(string.format("[MOD] Changed to %d: %s", resID, ok and "OK" or "FAILED"))
  return ok
end

-- Commands
_G.clothes = function(id, color, pattern)
  if not id then
    print("[MOD] Available clothes:")
    for i, c in ipairs(CLOTHES) do print(string.format("  %d. %s (ID: %d)", i, c.name, c.id)) end
    return
  end
  ModClothesChanger:Change(tonumber(id), color and tonumber(color), pattern and tonumber(pattern))
end

_G.preset = function(name)
  local presets = {
    casual = {{5001}, {5003}, {5005}},
    formal = {{5002}, {5003}, {5005}},
    random = {{math.random(5001,5006)}},
  }
  if presets[name] then 
    for _, r in ipairs(presets[name]) do ModClothesChanger:Change(r[1]) end
  end
end

_G.clothes_info = function()
  print("[MOD] Clothes Changer v2.0")
  print("  clothes(id) - Change to clothes ID")
  print("  clothes() - List all clothes")
  print("  preset(name) - Apply preset (casual, formal, random)")
  print("  clothes_info() - Show this help")
end

print("[MOD] Clothes Changer loaded! Type: clothes_info()")
