-- Pure Lua tests for Colors (Blazon token resolution and fallback).
-- Run: lua tests/test_colors.lua

local root = arg[0]:match("^(.*)[/\\]") or "."
local addonRoot = root .. "/../simple-disenchant-tooltip"

dofile(addonRoot .. "/Config.lua")
dofile(addonRoot .. "/Colors.lua")

local failures = 0
local function assert_eq(actual, expected, message)
  if actual ~= expected then
    failures = failures + 1
    print(string.format("FAIL: %s\n  expected: %s\n  actual:   %s", message, tostring(expected), tostring(actual)))
  else
    print("PASS: " .. message)
  end
end

local Colors = SimpleDisenchantTooltip.Colors
local Config = SimpleDisenchantTooltip.Config

assert_eq(Config.USE_BLAZON_COLORS, true, "USE_BLAZON_COLORS defaults true")

-- No Blazon: literal fallback.
Blazon = nil
local r, g, b = Colors:Get("HIGH")
assert_eq(r == 0.12 and g == 1 and b == 0.12, true, "fallback HIGH without Blazon")
assert_eq(Colors:Hex("CHAT_PREFIX"), "33ff99", "fallback chat prefix hex")
assert_eq(select(1, Colors:Get("NOPE")), 1, "unknown role is white")

-- Blazon present: token wins.
local asked
Blazon = { Tokens = { Color = function(name) asked = name; return { 0.25, 0.5, 0.75, 1 } end } }
r, g, b = Colors:Get("HIGH")
assert_eq(asked, "item-uncommon", "HIGH asks token item-uncommon")
assert_eq(r == 0.25 and g == 0.5 and b == 0.75, true, "token RGB used")
assert_eq(Colors:Hex("HIGH"), "4080bf", "hex derived from token")

-- Unknown token (nil) falls back.
Blazon = { Tokens = { Color = function() return nil end } }
assert_eq(select(1, Colors:Get("MEDIUM")), 1.0, "nil token falls back")

-- Erroring Blazon falls back.
Blazon = { Tokens = { Color = function() error("boom") end } }
assert_eq(select(2, Colors:Get("MEDIUM")), 0.82, "erroring token falls back")

-- Flag off ignores Blazon.
Blazon = { Tokens = { Color = function() return { 0, 0, 0, 1 } end } }
Config.USE_BLAZON_COLORS = false
assert_eq(select(1, Colors:Get("HIGH")), 0.12, "flag off uses fallback")

if failures > 0 then
  print(string.format("\n%d test(s) failed.", failures))
  os.exit(1)
end
print("\nAll tests passed.")
