-- Semantic colour roles. When the optional Blazon addon is installed (and Config.USE_BLAZON_COLORS
-- is true) each role resolves from a Blazon colour token (Blazon.Tokens.Color); otherwise the
-- literal fallback RGB is used. Roles never depend on Blazon being present.
SimpleDisenchantTooltip = SimpleDisenchantTooltip or {}

local Colors = {}
SimpleDisenchantTooltip.Colors = Colors

-- token: Blazon colour name; rgb: fallback in 0..1.
local ROLES = {
  HIGH = { token = "item-uncommon", rgb = { 0.12, 1.0, 0.12 } },
  MEDIUM = { token = "coin-gold", rgb = { 1.0, 0.82, 0.0 } },
  LOW = { token = "item-poor", rgb = { 0.55, 0.55, 0.55 } },
  UNKNOWN = { token = "gray-500", rgb = { 0.5, 0.5, 0.5 } },
  TOTAL_LABEL = { token = "coin-gold", rgb = { 1.0, 0.82, 0.0 } },
  TOTAL_VALUE = { token = "white", rgb = { 1, 1, 1 } },
  MUTED = { token = "item-poor", rgb = { 0.55, 0.55, 0.55 } },
  CHAT_PREFIX = { token = "emerald-400", rgb = { 0.2, 1.0, 0.6 } },
}

local function FromBlazon(role)
  local Config = SimpleDisenchantTooltip.Config
  if not (Config and Config.USE_BLAZON_COLORS == true) then
    return nil
  end
  local tokens = type(Blazon) == "table" and Blazon.Tokens
  if not (tokens and type(tokens.Color) == "function") then
    return nil
  end
  local ok, c = pcall(tokens.Color, role.token)
  if ok and type(c) == "table" and c[1] and c[2] and c[3] then
    return c[1], c[2], c[3]
  end
  return nil
end

-- r, g, b for a role name (see ROLES); unknown role returns white.
function Colors:Get(roleName)
  local role = ROLES[roleName]
  if not role then
    return 1, 1, 1
  end
  local r, g, b = FromBlazon(role)
  if r then
    return r, g, b
  end
  return role.rgb[1], role.rgb[2], role.rgb[3]
end

-- "rrggbb" hex for chat colour escapes (|cffRRGGBB).
function Colors:Hex(roleName)
  local r, g, b = self:Get(roleName)
  local function byte(v)
    return math.floor(v * 255 + 0.5)
  end
  return string.format("%02x%02x%02x", byte(r), byte(g), byte(b))
end
