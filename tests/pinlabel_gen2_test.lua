-- PIN on Gold's per-item menu, against an engine that asks for its words.
--
-- The engine used to print `SUBMENU_LABEL[id] or id`, so a row could be named
-- for what it does.  It reads the menu's words off the cartridge now and
-- raises for a row the cartridge has no word for, and this mod adds two of
-- those: opening ANY item's menu in the PACK stopped the game.
--
-- The PACK below is the engine's shape reduced to the four methods the arm
-- wraps and the one it answers for, raising exactly where the engine raises.
--
-- Run:  lua5.4 tests/pinlabel_gen2_test.lua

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

-- `labels` false is the engine from before the change, with no such method.
local function packWith(labels)
  local PackMenu = {}
  PackMenu.__index = PackMenu
  function PackMenu:rebuild() end
  function PackMenu:update() end
  function PackMenu:pocket() return { id = "ITEM" } end
  function PackMenu:ensureVisible() end
  function PackMenu:chooseSubmenu() self.chose = true end
  function PackMenu:submenuRows() return { "use", "give", "quit" } end
  if labels then
    function PackMenu:submenuLabel(id)
      local words = { use = "USE", give = "GIVE", quit = "QUIT" }
      if not words[id] then
        error("events.lua has no packSubmenu row for " .. tostring(id), 2)
      end
      return words[id]
    end
  end
  package.loaded["src.ui.gen2.PackMenu"] = PackMenu

  local saved = {}
  local mod = {
    path = ".",
    log = { info = function() end, warn = function() end },
    options = { get = function() return true end },
    save = { get = function(_, key) return saved[key] end,
             set = function(_, key, value) saved[key] = value end },
  }
  local arm = assert(loadfile("modules/Gen1ModernBag/gen2.lua"))().new(mod)
  ok(arm.install(), "the arm installs")
  return setmetatable({ rows = {}, index = 1 }, PackMenu), PackMenu
end

local function labels(pack)
  local out = {}
  for _, id in ipairs(pack:submenuRows("POTION")) do
    local fine, label = pcall(pack.submenuLabel, pack, id)
    out[#out + 1] = fine and label or ("RAISED: " .. tostring(label))
  end
  return table.concat(out, " ")
end

do
  local pack = packWith(true)
  local before = labels(pack)
  ok(before == "USE GIVE QUIT PIN", "every row has its word: " .. before)

  pack.submenu = { row = { id = "POTION" }, rows = { "PIN" }, index = 1 }
  pack:chooseSubmenu()
  local after = labels(pack)
  ok(after == "USE GIVE QUIT UNPIN", "and once it is pinned: " .. after)

  ok(not pcall(pack.submenuLabel, pack, "nonsense"),
     "anything else is still the engine's to answer")
end

do
  local _, PackMenu = packWith(false)
  ok(PackMenu.submenuLabel == nil,
     "an engine that never asks is not given the method")
end

io.write(("pinlabel_gen2: %d passed, %d failed\n"):format(passed, failed))
os.exit(failed == 0 and 0 or 1)
