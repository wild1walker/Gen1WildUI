-- A switch with nothing behind it.
--
-- A feature that stands down on this game never registers its setting, and a
-- menu can still be drawing its row -- the other half's, or one of its own.
-- LEFT or RIGHT on one indexed nil and stopped the game (REUSABLE TMS and
-- FORGET HM MOVES on Crystal).
--
-- Run:  luajit tests/deadswitch_test.lua

local handle = assert(io.open("runtime/menu.lua"))
local source = handle:read("*a")
handle:close()
local body = assert(source:match("\n(local function stepValue%(.-\nend)\n"),
                    "could not find stepValue in runtime/menu.lua")
local stepValue = assert((loadstring or load)(body .. "\nreturn stepValue"))()

local failed = 0
local function ok(condition, description)
  if not condition then
    failed = failed + 1
    io.write("  FAIL  ", description, "\n")
  end
end

local fine, value = pcall(stepValue, nil, true, 1)
ok(fine and value == true, "a switch with no setting stays where it is: "
  .. tostring(value))
ok(stepValue({ type = "toggle" }, true, 1) == false, "a real one still turns")

io.write(("deadswitch: %s\n"):format(failed == 0 and "ok" or "failed"))
os.exit(failed == 0 and 0 or 1)
