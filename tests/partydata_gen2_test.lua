-- An egg and a fainted POKeMON on Gold's party list.
--
-- The engine reads EGG and FNT off the cartridge now, so `PartyMenu.rowFor`
-- has to be handed the game's data and raises without it.  The panel was not
-- handing it over, so a party with either one in it lost the set's frame for
-- the rest of the session.
--
-- `rowFor` below raises exactly where the engine's does; the drawing is noop.
--
-- Run:  luajit tests/partydata_gen2_test.lua

package.path = "./?.lua;" .. package.path

local passed, failed = 0, 0
local function ok(condition, description)
  if condition then
    passed = passed + 1
  else
    failed = failed + 1
    io.write("  FAIL  ", description, "\n")
  end
end

local noop = function() end
local function quiet(over)
  return setmetatable(over or {}, { __index = function() return noop end })
end

local printed = {}
package.loaded["src.ui.gen2.Chrome"] = quiet({
  DEFAULT_BOX_PALETTE = { { 255, 255, 255 }, { 255, 255, 255 },
                          { 255, 255, 255 }, { 0, 0, 0 } },
  print = function(text) printed[#printed + 1] = tostring(text) end,
})
package.loaded["src.render.Font"] = quiet({ width = function() return 48 end })
package.loaded["src.core.Strings"] = function(text) return text end
_G.love = { graphics = quiet() }

local function word(data, label)
  local text = data and data.text and data.text[label]
  if not text then error("ROM text " .. label .. " is not in the cache", 2) end
  return text
end

local PartyMenu = { PROMPTS = {} }
PartyMenu.__index = PartyMenu
for _, name in ipairs({ "drawIcon", "drawHpBar", "tmhmAble", "drawSubmenu",
                        "itemResultClimbing", "isCancel" }) do
  PartyMenu[name] = noop
end
function PartyMenu:iconX() return 8 end
function PartyMenu:iconBob() return 0 end
function PartyMenu:shownHpFor(_, mon) return mon.hp end
function PartyMenu.rowFor(mon, hp, _, data)
  if mon.isEgg then return { name = word(data, "String_Egg") } end
  return { name = mon.nickname, hp = tostring(hp), level = "5",
           status = hp <= 0 and word(data, "FaintedLabel") or nil }
end
local fellBack = 0
PartyMenu.drawPanel = function() fellBack = fellBack + 1 end
package.loaded["src.ui.gen2.PartyMenu"] = PartyMenu

local warned
local mod = {
  path = ".",
  log = { info = noop, warn = function(_, text, why)
    warned = tostring(text):format(tostring(why))
  end },
  options = { get = function() return true end },
}
local panel = assert(loadfile("modules/Gen1Party/gen2panel.lua"))()
panel = type(panel) == "function" and panel(mod) or panel.new(mod)
ok(panel.install(), "the panel installs")

local screen = setmetatable({
  index = 1,
  game = { data = { text = { String_Egg = "EGG", FaintedLabel = "FNT" } } },
  party = {
    { nickname = "TOTO", hp = 20, maxHp = 20 },
    { nickname = "RATTY", hp = 0, maxHp = 18 },
    { isEgg = true, hp = 0 },
  },
}, PartyMenu)
screen:drawPanel()

ok(fellBack == 0, "the party keeps the set's frame: " .. tostring(warned))
local all = " " .. table.concat(printed, " ") .. " "
ok(all:find(" FNT ", 1, true), "a fainted POKeMON says so:" .. all)
ok(all:find(" EGG ", 1, true), "and an egg is an EGG:" .. all)

io.write(("partydata_gen2: %d passed, %d failed\n"):format(passed, failed))
os.exit(failed == 0 and 0 or 1)
