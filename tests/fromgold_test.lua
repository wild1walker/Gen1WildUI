-- A Gold POKeMON out of the GLOBAL BOX on Red, through the ENGINE's converter.
--
-- The other suites stand up a Convert of their own, and that is how this got
-- through: the engine's started asking the Gen 2 dataset whether the species
-- exists, this mod hands it none on a Gen 1 game, and every withdrawal of a
-- Gen 2 POKeMON was refused while the stand-in went on saying yes.
--
-- Run:  GEN1RECOMP=<gen1recomp checkout> luajit tests/fromgold_test.lua

local ENGINE = os.getenv("GEN1RECOMP")
if not ENGINE then
  for _, prefix in ipairs({ "..", "../..", "../../..", "../../../.." }) do
    for _, name in ipairs({ "/bryanthaboi/gen1recomp", "/gen1recomp" }) do
      local probe = io.open(prefix .. name .. "/src/online/Convert.lua")
      if probe then probe:close() ENGINE = ENGINE or (prefix .. name) end
    end
  end
end
if not ENGINE or not pcall(require, "bit") then
  io.write("fromgold: SKIPPED -- needs LuaJIT and a gen1recomp checkout\n")
  os.exit(0)
end
package.path = ENGINE .. "/?.lua;" .. package.path

local passed, failed = 0, 0
local function ok(condition, description)
  if condition then
    passed = passed + 1
  else
    failed = failed + 1
    io.write("  FAIL  ", description, "\n")
  end
end

-- the shipped call, lifted out of globalpane.lua rather than restated
local handle = assert(io.open("modules/Gen1BillsBox/globalpane.lua"))
local source = handle:read("*a")
handle:close()
local call = assert(source:match("(local far = .-Convert%.toGen1%b())")
                    or source:match("(out, reason = Convert%.toGen1%b())"),
                    "could not find the Gen 2 -> Gen 1 call")
local withdraw = assert((loadstring or load)(
  "local Convert, mon, data = ...\nlocal out, reason\n" .. call
    .. "\nreturn out, reason"))
local Convert = require("src.online.Convert")

local base = { hp = 39, attack = 52, defense = 43, speed = 65, special = 50 }
local RED = {
  growth_rates = require("src.pokemon.Growth").RATES,
  moves = { TACKLE = { id = "TACKLE", pp = 35 } },
  pokemon = { CHARMANDER = { id = "CHARMANDER", dex = 4, base = base,
                             baseStats = base, growthRate = "MEDIUM_SLOW" } },
}
local function gold(species)
  return {
    species = species, level = 12, hp = 30, maxHp = 34, nickname = species,
    dvs = { attack = 8, defense = 8, speed = 8, special = 8 },
    stats = { hp = 34, attack = 18, defense = 16, speed = 21,
              specialAttack = 19, specialDefense = 17 },
    moves = { { id = "TACKLE", pp = 30, maxPp = 35, ppUps = 0 } },
  }
end

local fine, out, why = pcall(withdraw, Convert, gold("CHARMANDER"), RED)
ok(fine and type(out) == "table",
   "Red takes a CHARMANDER from Gold: " .. tostring(fine and why or out))
if fine and type(out) == "table" then
  ok(out.species == "CHARMANDER" and out.level == 12, "the same one")
  ok(out.moves[1].id == "TACKLE" and out.moves[1].pp == 30, "with its moves")
  ok(type(out.stats) == "table" and out.stats.special, "in Red's own stats")
end

fine, out, why = pcall(withdraw, Convert, gold("TOTODILE"), RED)
ok(fine and out == nil and why == "species_too_new",
   "and still refuses one Red has never heard of: " .. tostring(why))

io.write(("fromgold: %d passed, %d failed\n"):format(passed, failed))
os.exit(failed == 0 and 0 or 1)
