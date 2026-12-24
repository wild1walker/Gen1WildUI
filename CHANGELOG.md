# Changelog

## 1.44.2

Gen1ModernBag 1.14.1, Gen1BillsBox 1.14.1, Gen1Party 1.9.2.

### Fixed on Gold, Silver and Crystal

Newer versions of the game read many of their own words off the cartridge, and
stop when a mod asks for one the old way. Four places did.

- **Opening an item's menu in the PACK no longer stops the game.** The PIN row
  had no word on the cartridge.
- **The POKéMON BOX opens again.** It stopped the game while any box still had
  its own name.
- **An egg or a fainted POKéMON no longer costs the party its frame.**
- A picture that brings its own colours keeps them on the SUMMARY page.

### Fixed everywhere

- **A POKéMON from Gold, Silver or Crystal comes out of the GLOBAL BOX on Red,
  Blue and Yellow again.** Since game version 0.4.0 every one was refused. None
  were lost; they stayed in the box.
- A switch for a feature this game does not have can no longer stop the game.

## 1.44.1

Gen1Arena 0.38.1.

- **No more dark bars down the sides of a 3D battle.** With a voxel mod
  drawing the battle and the game's own **BATTLE BG** on `WORLD`, everything
  outside the middle of the screen was darkened, the HP boxes included. That
  dimming is meant for the overworld around a flat battle, and is now lifted
  whenever a 3D battle is on screen. A flat battle on `WORLD` keeps it, and
  your setting is not changed.
- Three Gold, Silver and Crystal test suites follow the engine's move to
  reading its words and flags off the cartridge. Nothing they cover changed.

## 1.44.0

Gen1Arena 0.38.0.

- **Every backdrop fills the screen, like the route's.** The backdrops end in
  a flat band of colour, the strip the message box covers on the cart, and
  the side bars stopped at it: on a 4:3 screen the bottom quarter of each side
  bar was black beside the message box, and with no box up the field showed
  the band as a flat slab. Only the route backdrop, drawn without a band,
  filled the screen. The band is now filled when the picture loads, with the
  ground just above it mirrored downward, so every scene runs to the bottom of
  the screen. With **CLEAR BOXES** turned up, that ground now shows through the
  message box where the flat band used to.
- Nothing changes on FireRed, LeafGreen and Emerald, where the bundle has
  always carried BACKDROPS' GBA half. The standalone Gen1Arena zip did not
  (0.37.0 and 0.37.1) and is fixed in 0.38.0.

## 1.43.1

Gen1Arena 0.37.1.

- **The backdrop covers the edges again on BATTLE BG = WORLD** (Gold, Silver,
  Crystal). 1.43.0 left the whole surround of a WORLD battle to the world,
  which took the picture out of the side bars too: on a 4:3 screen the dimmed
  overworld showed either side of the field. The picture goes into the side
  bars again, the strip beside the message box takes the letterbox colour as
  on the other settings, and the world keeps only what the picture never
  covers. **EDGE TO EDGE** off leaves all of it to the world.
- **BATTLE HUD = EXTENDED keeps its HUD** with a backdrop up: a docked wide
  battle's HUD and menus sit in what were the bars above and below the
  field, and those bars were painted over them.
- **Touch skins with a screen cutout** (and viewport layouts) get the bars
  where the battle is, instead of a bar painted across it.

## 1.43.0

Gen1Arena 0.37.0, Gen1BillsBox 1.14.0, Gen1BattleUI 1.8.2 and Gen1Party 1.9.1
— the bug thread, and FireRed, LeafGreen and Emerald.

- **FireRed, LeafGreen and Emerald.** The manifest claims `gen3`, and on a Gen 3
  boot **BACKDROPS** installs and nothing else: the art is FireRed battle-field
  art, and it goes back onto the GBA field 1:1, picked from the cart's terrain
  and the map. The rest of the bundle is
  screens the GBA already draws, so it stands down — not loaded at all. On Gen 3
  a feature runs only when `features.lua` says `gen3`, and the bundle's menu,
  theme and mattes are not installed: options are in the engine's own GBA mod
  manager. `runtime/bundle.lua` knows three generations, not two.
- **Pokémon from the GLOBAL BOX count in the Pokédex** (Gen1BillsBox). On Gold
  a withdrawal only ever marked the species seen; it is caught now, and loading
  a save sweeps the party and the boxes once so earlier ones count too. A
  pick-up that is put straight back does not count.
- **The Bug-Catching Contest gets the battle grid** (Gen1BattleUI), with
  `PARKBALL×20` fitted so the count stays whole.
- **Gold's backdrops** (Gen1Arena): TIME OF DAY follows the map's own night and
  morning; CLEAR BOXES lays the bottom strip's box paper at 90% to 0% (boxes
  over the HUD and the pics keep theirs); BATTLE BG = WORLD keeps the world
  round the battle instead of black; the Lighthouse and towers are halls; sea
  or lake by fishing group; a trainer battle opens without a stall on a
  handheld; white inside the player's back pic stays white.
- **Party icons in colour and keyed pictures survive the engine's inline
  palette binds** on Gold (`runtime/icons2.lua`, `theme2.lua`, `cutout2.lua`).
- **On Gold's party page the hovered POKéMON walks again, and the one MOVE
  carries flashes** (Gen1Party), with RULED ICONS on as it is by default: the
  panel never asked the engine's `iconX`, which is where both read which row
  is being drawn. The hovered icon also bobs by its HP, as the cart's does.
- **Full-colour party icons stay in colour on a newer engine.** Its Gold party
  menu hands back an icon's `trueColor` with the frame, to keep a full-colour
  icon off the palette shader; "only the hovered icon walks" kept the first
  two answers and dropped that one. Everything comes through now, and the
  walk follows the engine's own speed, which on a newer one is the cart's
  HP-band speed.
- `tools/check.py` checks a feature's Gen 3 entry exists.

## 1.42.0

Gen1Arena 0.35.0 and 0.36.0.

- **A new grass backdrop, for testing.** Author's art, installed byte for byte
  into the four slots a grass battle can reach. It carries no flat bottom
  band — the grass runs to the last row — so there is nothing for the
  letterbox to trim and the bar at the bottom of the wings is gone at the
  source.

  It is 256 × 144, which is narrower than today's 304-wide art: on a 2340 px
  landscape phone it covers 1792 px against 2128, so the black either side
  grows from 106 px to 274 px. It is also narrower than the wide battle
  surface, so under BATTLE LAYOUT = WIDE it is scaled up 1.1875× with 13 rows
  cropped top and bottom. Under BATTLE LAYOUT = CLASSIC — the default — it is
  placed 1:1 with 48 authored columns either side of the screen.

- **Art bigger than the battle surface is placed 1:1 and cropped by the
  display**, instead of being cover-fitted. Cover-fitting a 608 × 288 file
  onto a 304 × 144 surface scales it back *down* to 304 × 144 and throws every
  extra pixel away: with the same aspect as the surface, bigger art covers
  exactly the surface and nothing more, however big it is.

  Oversized art now goes down at 1:1 with its centre on the surface's centre,
  so the middle 304 × 144 lands exactly where the old art did and the mon do
  not move. Both rules live in one function that the field paint and the bar
  paint share, so they cannot drift apart — that drift was the
  picture-in-picture bug.

  Nothing changes for art authored at the surface's size, which is everything
  else that ships.

## 1.41.0

Gen1Arena 0.34.0.

- **The bar of solid colour at the bottom is gone.** Reported with both of
  them circled in red, on BATTLE SIZE = FIXED, which otherwise looked right.

  It is the artwork, and it is the artwork being correct. Every backdrop is
  authored with its last rows in one flat colour, because those are the rows
  the cart's message box sits on — 48 of them on the 160-wide art, exactly the
  box's six tiles, and 40 on the 304-wide art. On the game screen nobody ever
  sees them. The *bars* see them: on the classic surface the mod bleeds the
  wide art into the wings either side, and out there the cart has no message
  box, so the band arrives as a slab.

  The bars stop at it now. The wings' bottom edge lands level with the top of
  the message box. The band is measured off each file rather than assumed, so
  re-authored art is followed.

  Cutting it off is also the only version of this that moves nothing:
  cropping the band and re-covering would zoom the picture by 144/104, which
  lifts the horizon past the enemy's feet and stands it in the sky.

## 1.40.0

Gen1Arena 0.33.0.

- **The bars now go round the battle.** On Gold and Crystal they were going
  round a rectangle the battle isn't in.

  The engine's `render.letterbox` payload reports the CLASSIC 160x144 panel at
  the classic integer scale, whatever the battle is actually doing. A wide
  battle is a 304x144 surface at its own scale, in its own place. On a
  1600x900 window with BATTLE LAYOUT = WIDE and BATTLE SIZE = FIXED the battle
  is at 40,90 1520x720 and the payload says 320,18 960x864 — so the "bars"
  ran 280 columns of black straight onto the battle down each side, and left
  the 90 rows of real surround above and below it to the engine's white paper.

  That is both halves of the report: the giant white box around the top, and
  the background filled with a square pasted on top of it. CLASSIC + FIXED is
  the one shape the payload does describe, which is why it took this long to
  find.

  The rect is asked of the engine now, through the two calls `WideBattle.draw`
  itself uses, while the live battle is in hand. Gen 1 and Gold's classic
  fixed battle keep the payload, which is right for them.

- **A render harness**, `tools/arenaview` in Gen1Arena. It composes the Gen 2
  battle frame in the engine's own order — from a line-referenced
  transcription of Chrome, WideBattle and Game2 — with the real backdrops and
  the real bleed code, and saves a PNG for every display size, layout, fit and
  UI LETTERBOX. The last three arena changes were argued on paper and judged
  worse on a phone; this one was looked at first.

## 1.39.0

Gen1Arena 0.32.0.

- **Reverted 1.38.0's FILL zoom.** It made the backdrop reach every edge of the
  window, and on a handheld it lands beside a battle surface the engine has
  scaled by a different rule — so the screen carries the scene at two
  magnifications with the surface's edge as the join. A picture-in-picture,
  which is worse than the bars it removed.

  Under FILL the viewport handed to the mod does not describe the scale the
  surface was actually drawn at, so the two halves cannot be reconciled from
  the numbers available. Out until that is settled against a real frame.

## 1.38.0

Gen1Arena 0.31.0.

- **BATTLE SIZE = FILL fills the screen.** FILL means "no bars", and the
  engine's own FILL gets half of it: the battle surface is scaled to the
  window's height, which closes the bands above and below and leaves the ones
  at the sides, because a 10:9 or 19:9 surface is not the shape of a display.

  The backdrop closes them now. Unlike the surface it is allowed to hang off
  the edge — nothing outside the surface is interactive — so under FILL it is
  drawn big enough to reach every edge of the window, on both cartridges and
  both layouts.

  The battlers still land where they belong: the zoom is the smallest one that
  can cover, it is anchored on the surface's own centre so the displacement is
  least exactly where the battlers and HUD are, and it only slides off that
  centre when the surface itself sits off-centre in the window — then by the
  minimum that covers, never past it.

  Under FIXED nothing changes.

## 1.37.0

Gen1Arena 0.30.0.

- **Reverted 1.36.0's bottom band.** It filled everything below the backdrop
  with the picture's own bottom row, on the reasoning that the row is a flat
  field colour so extending it could not smear. On a phone it is a flat slab
  of yellow-green across the bottom quarter of the display, next to a white
  surround — worse than the plain surround it replaced.

  The bands above and below the backdrop are the surround's colour again. The
  art is 144 rows; reaching the top and bottom edges of a modern display needs
  rows that exist.

## 1.36.0

Gen1Arena 0.29.0.

- **The ground runs on to the bottom of the display.** Below the backdrop
  there is no more backdrop — the art is 144 rows — so 1.35.0 left the band
  under it as the surround's colour. It doesn't have to be: every wide
  backdrop in the pack has a perfectly flat bottom row, because that is the
  field the cart's text box sits on, so that row simply carries on downwards.
  It is the same colour it already is, which makes it an extension of the
  picture rather than a smear, and no seam can show.

  The band *above* keeps the surround's colour, and that is deliberate: the
  top row is sky or ceiling on every backdrop, so pulling it up would be the
  stretching 1.35.0 removed.

### Fixed

- **A backdrop that vanished after the first frame of a battle.** 1.35.0's
  letterbox placement returned one more value than its own cache did, so the
  first frame was right and every frame after it threw — inside a `pcall`,
  which turned it into a log line and a battle with no bars at all. Caught by
  a test written for the band above.

## 1.35.0

Gen1Arena 0.28.0, the arena composition report.

- **One photograph, at one scale.** Reported with a Crystal battle at BATTLE
  SIZE = FILL: a crisp rectangle of backdrop in the middle of the screen and a
  visibly bigger, blurrier copy of the same scene around it, with a hard seam
  between them. The field is painted on the battle surface and the engine
  scales that surface to the window; the bars around it were being filled by
  cover-fitting the same picture to the *whole window*, a different and always
  larger scale. One photograph at two magnifications, joined at the surface's
  edge. The bars take the surface's own scale and alignment now, so the
  composite is one continuous image, and nothing is stretched to reach.

- **The art is picked for the shape of the screen, not for the setting.**
  BATTLE LAYOUT picks the surface; the art used to be picked to match it,
  which is right only while the surface is the whole picture. As soon as the
  window is wider there are side bars, and a 160-wide backdrop has nothing
  outside itself to put in them. A 304×144 one has 72 authored columns each
  side, so that is what gets asked for — on the classic surface too, centred
  at 1:1 so the field is exactly the picture it always was.

  This is what makes FILL and FIXED behave on both cartridges: the rule reads
  the shape of the composition rather than which option was set.

## 1.34.0

Gen1Arena 0.27.0, the EDGE TO EDGE report.

- **Turning EDGE TO EDGE off left the backdrop standing in a white frame.**
  Reported with two screenshots side by side, every other mod disabled, on a
  PC window and a handheld both.

  The white was never the mod's paint. The engine fills the void around the
  screen with the paper shade for any state that asks for a white surround,
  and a battle asks *because its field is white paper* — so the paper reads as
  running off the edges instead of stopping at a rectangle. Put a photograph
  in the field and that premise is gone: the surround is then the only white
  left, and a white rectangle around a picture is a frame, not an edge.

  So off no longer means "leave the bars alone". The picture stops at the
  surface and the bars go black — the engine's own default for a screen that
  never asked for paper, the same thing BATTLE BG = BLACK and FAITHFUL RATIO's
  mobile lock already give. The toggle is back to meaning the one thing its
  label says: whether the picture reaches the edges.

  UI LETTERBOX still wins. BLACK, WHITE and PALETTE come back as whatever you
  set; only AUTO, which was deducing white from the battle's own request,
  changes. And a battle the backdrop did not take is untouched — white paper
  running off the edge of the screen is right when the field really is white
  paper.

## 1.33.0

Two Gen 2 reports, both fixed at the source.

- **A full-colour trainer is cut out of its square too** (Gen1Arena 0.26.0).
  Reported as "some trainers didn't appear with the background removed" — a
  SAILOR in a white box beside a player whose box was gone. The gate was a
  colour *count*: four is a 2bpp cart pic exactly, and a replacement trainer
  has a dozen, so every one was refused and the refusal cached. The count was
  standing in for "is this a figure in a field", which the **border** answers
  directly. Art that bleeds to its own edge is still left alone.

- **The AREA page can say GIFT** (Gen1Dex 1.12.0). Reported twice — the
  starters missing from the dex's area search, and EEVEE saying no area after
  being met on Route 34. Bill's house is on Route 34, so both are the same
  thing: a POKéMON somebody hands you. The data was never missing; there was
  simply no reading for a gift, so the page fell through to NO RECORD REMAINS.
  It is read out of the cart's own `givepoke` now, species and level and all.

## 1.32.0

- **The battle is not greyscale any more** (Gen1Arena 0.25.1). Reported three
  times, and the screenshot said it in one line: every pixel of the game
  screen was one of three DMG shades, and the one thing still in colour was
  the EXP bar — which is the one thing that clears the shader before it
  paints. The backdrop is drawn *into* the cart's own draw, from a shim on
  `love.graphics.rectangle`, so whatever shader the caller had bound was still
  bound: the palette shader answers every pixel with one of four entries
  chosen off its red channel, and a FireRed terrain scene came back as four
  greys. It paints with the shader down and hands it back now.

- **The GLOBAL BOX keeps its holes, and it sorts** (Gen1BillsBox 1.13.0). It
  was a queue — the view was the union sorted by when each POKéMON was sent,
  and a cell was an index into it — so it closed up behind every withdrawal
  and its order belonged to other saves' files. A cell is a position now, kept
  in this save's own arrangement: a hole stays a hole, a POKéMON put down on a
  cell lands in it, B puts one back where it came from, and SORT and UNDO are
  on the popup on a global page.

- **A POKéMON taken out of the GLOBAL BOX is registered in the POKéDEX.** It
  may have been caught by a cartridge this save has never met. Seen and owned,
  which is what the link trade already did.

## 1.31.0

- **SEND is on the party half of the box screen** (Gen1BillsBox 1.11.1).
  Selecting a party member there offered STATS and CANCEL and nothing else.
  The row was left off on purpose, and the reason was about the wrong thing:
  the *party menu's* SEND empties `save.party` directly, which from this
  screen would leave its own row bookkeeping — and, on Gold, its mail slots —
  describing a POKéMON that is no longer in the party.

  A reason for the party half to have **its own** SEND, then, not none. It
  makes the move the way this screen already makes it every time the cursor
  lifts a POKéMON out: the pick-up's own last-POKéMON refusal in its own
  words, the DEPOSITED tail, the letters behind it moved up with it on Gold,
  and back into the row it came from if the store turns it away. It confirms,
  where the box's SEND does not — out of the party is a POKéMON leaving your
  team.

## 1.30.2

- **Moving several POKéMON out of the GLOBAL BOX took the wrong ones**
  (Gen1BillsBox 1.10.1). A mark records where a POKéMON is, which is enough in
  a cartridge box — those keep their arrangement, so taking one out leaves
  every other cell where it was. The GLOBAL BOX is a **queue**: a withdrawal
  closes it up and every cell after the gap moves down one. So the first mark
  came out right, the second took whatever had moved into its cell, and the
  last ran off the end and said "That can't be sent." Mark ONE and TWO and you
  moved ONE and THREE.

  A mark on a global page carries the entry's id now, and every take resolves
  it to where that POKéMON is at the moment of the take. Both box screens.

## 1.30.1

- **The caught marker and the EXP bar, under DARK.** Reported a third time,
  unchanged, because 1.29.1 only took away half of the ring.

  A ring is a ring whether a brush or a palette makes it. 1.29.1 stopped
  *painting* the one-pixel skirt round a mod's own flat colour, and left
  `withArt` growing that mod's rectangle by one pixel on every side and zoning
  the result `ART_PAGE` — a palette that pins **both ends to black**, written
  for a ring with flat black paint in it. The renderer re-blits the rect
  itself raw, so the grown pixel is the only ground that palette is ever read
  through, and on Red that ground is the white HUD panel. White in, black out:
  the identical pixel, in the identical place, drawn by the zone instead of by
  the brush.

  - the EXP bar is one rect, so its ring was a complete outline round the blue
    fill;
  - the POKéBALL is seven rects, one per row-run, so each ring reached into
    the concave corners the next row has not drawn and the row above never
    draws — twelve black pixels inside its own 7x7.

  A rect a caller marked flat is now zoned **as itself**: nothing grown,
  nothing ringed, and the raw re-blit lands on exactly the rectangle the zone
  covers. The ordinary mark keeps its grown zone, because it has a skirt in it
  and that is what the black ends were for.

  `tests/battleart_test.lua` counts the ring in the ZONE LIST as well as in
  the paint, which is what it was missing: twelve stray pixels in the ball's
  corners with the ordinary mark, zero with the flat one, and the bar's zone
  equal to the bar. Both new assertions fail against 1.29.1.

## 1.30.0

- **Anything drawn over a POKéMON in the box came back inverted**
  (Gen1BillsBox 1.10.0). Reported with a screenshot: the STATS/RELEASE popup
  with white blocks punched through it, in a grid, exactly the size and
  position of the cells underneath. A true-colour mark says *this rectangle is
  re-blitted raw at composite time*, and by then the popup is drawn over part
  of it — so the overlap came back the one colour the theme did not touch. An
  icon a menu is covering does not claim true colour any more.

- **SELECT marks, and A moves everything marked.** Mark six in BOX 1, walk to
  BOX 3, press A. The marks survive a box change; B clears them; a box with
  room for some but not all of them takes none and says so.

- **SORT moved from SELECT into the popup START opens**, beside the other
  verbs — which is what freed SELECT. UNDO came with it.

- **SEND is on the box popup too**, not only the party menu's, and it is the
  box's own move rather than the party's.

All four on both cartridges.

## 1.29.1

- **The caught marker and the EXP bar, under DARK.** Reported twice, and the
  first fix was for the wrong half.

  DARK paints a one-pixel ring round every true-colour mark inside a box,
  suppressed only where it lands inside a rect **already** recorded. That is
  right for art the theme did not draw — a raw-blitted icon whose edge bleeds
  a sliver of the paper behind it. It is wrong for a mod that painted its own
  flat colour and knows exactly which pixels it painted:

  - the caught indicator's POKéBALL is marked one contiguous run per row, so
    each run's ring reached into the **concave corners** the next row has not
    drawn yet and the row above never draws at all — twelve pixels of dark
    inside its own 7x7, which is the rounded blob.
  - the EXP bar is one flat rect, so its ring was a complete outline round it,
    drawn on the light HUD panel: a black box round the blue fill.

  The theme publishes a **flat mark** now. It records the rect — the ART_PAGE
  zone is what keeps the colour, and every true-colour rect needs one whether
  or not it wants an outline — and draws nothing round it. Reached by name,
  falling back to the ordinary mark, because Gen1WildQOL carries no
  `runtime/theme.lua` and no `mod.theme`: a contract routed through the theme
  object could not have reached the POKéBALL at all.

- **A level-up no longer takes the rest of the frame's colour with it**
  (Gen1BattleUI 1.8.1). The EXP burst marked 192 rectangles in one frame —
  twenty-four pixels a particle, eight particles — against a cap of forty, so
  everything past the fortieth mark lost its zone and came back unthemed.
  Which on a level-up is the bar's own mark and the caught indicator's. The
  particle is a circle, and a circle that size is exactly three rectangles;
  eight of them now cost 24 rects instead of 192.

## 1.29.0

- **The GLOBAL BOX holds both generations, each POKéMON in its own shape**
  (Gen1BillsBox 1.9.0). It kept one shape, Gen 1's — so Gold had to convert on
  the way *in*, which mounted a whole Gen 1 dataset behind a keypress, was
  unusable with no Gen 1 game imported, and reported every failure as the same
  "RED, BLUE or YELLOW must be imported" whether or not that was the problem.
  A player whose games are all Gen 2 could never put a Johto POKéMON in.

  A deposit converts nothing now, from either game, and nothing is ever
  mounted. A withdrawal converts only when the POKéMON crosses generations, on
  the live game's own data. The Time Capsule's refusals move to where they
  belong — a Johto POKéMON goes into the box from Gold and will not come out
  on Red, where it is drawn as a **?** rather than as an empty-looking cell.
  Boxes written by the old build are read and migrated in place.

- **A refusal ran off the right edge of Gold's message box.** Every refusal is
  written with the engine's page break; Red's text box pages on it and this
  screen did not, so it printed the first line and then everything else off
  the side of the screen. A and B turn the page now.

## 1.28.2

- **The GLOBAL BOX is a feature of the box mod, not of a cartridge**
  (Gen1BillsBox 1.8.3). It always was in the code — it reads a plain
  playthrough's save slots as well as a cartridge's — but nothing proved it
  and everything written about it said "cartridge". Install the suite on a
  plain RED and a plain GOLD and the box is shared between them with no
  cartridge anywhere. Covered against the engine's real `SaveData` now: three
  saves, two of them cartridges and one a plain GOLD, one box.

- **"RED is not imported" named the wrong game.** Sending *from* a Gen 2 game
  needs a Gen 1 dataset and any of RED, BLUE or YELLOW will do. The line names
  all three now.

- **A refusal that ran off the end of the text box.** "That can't be sent." is
  nineteen columns in an eighteen-column box. Every refusal is measured
  against the box now.

## 1.28.1

- **A POKéMON sent from Wild Green is in Wild Crystal's GLOBAL BOX**
  (Gen1BillsBox 1.8.2). Reported as exactly that, and it was not: the other
  cartridge's outbox was invisible, so the box read empty on every save but
  the one you were in.

  The cause is in *this* bundle. Every vendored mod's `mod.save` here is a
  facade that prefixes each key with the feature's id
  (`runtime/facade.lua`, `keyedProxy`/`joinKey`) — so what the box mod writes
  as `globalbox` is filed as `box.globalbox`. Invisible to the mod, which
  reads back through the same proxy; fatal to a feature that reads *other*
  saves raw off disk and was looking for the bare key. A bucket is found by
  its shape now rather than by its key, which holds for this prefix, a
  different one later, and the standalone mod's bare key alike.

## 1.28.0

- **The GLOBAL BOX** (Gen1BillsBox 1.8.0, 1.8.1). Past the last of your
  cartridge's boxes the box header keeps going: **GLOBAL 1**, and another page
  every time the last one fills. It is one box shared by every save on your
  installation — deposit a POKéMON on Wild Green, withdraw it on Wild Crystal
  — and there is a **SEND** row on a POKéMON's own popup in the party menu, on
  both games, for the times you would rather not open the PC at all.

  **It lives inside the saves.** Save sync carries exactly two things: save
  slot sources and the mod roster. So the box is not one list — every save
  carries its own outbox in its mod data, and the GLOBAL pages are all of them
  laid end to end. Your own save's outbox is the only thing you ever write;
  every other save is read read-only; and withdrawing one that came from
  another save writes a *claim* into yours, which every cartridge reads, so it
  leaves the box everywhere at once and the save still holding it lets go on
  its next boot. It syncs, it backs up, and it rolls back with the save that
  holds it.

  What may live in it is the **Time Capsule's** rule, reused rather than
  restated: a Johto species, a Gen 2 move, a held MAIL or an EGG is refused
  with the cartridge's own reason. A shared page has no gaps, no swap, no SORT
  and no RELEASE, each one a consequence of the store being shared rather than
  a decision taken for its own sake.

  Two switches: **GLOBAL BOX** turns the pages off, **SEND ROW** turns the row
  off. With the first off the box screen is the twelve — or fourteen — it
  always was.

## 1.27.4

- **The box walks its POKéMON at the same speed the party list does**
  (Gen1BillsBox 1.7.2). 1.27.3 fixed *which* two frames the walk uses; this is
  how fast it plays them. The box was driving the icon clock at **double** rate
  to match the Gen 1 box's `ANIM_STEPS = 8` — but Red's box animates by
  *mirroring* one frame, where Gold's icons are a two-pose *walk*, so eight
  steps of Gold's is the walk at double speed. The box even draws a party
  column of its own, so the same POKéMON was walking at one speed there and
  another in PARTY MENU. One cadence now, Gold's own sixteen.

## 1.27.3

- **POKéMON in the box and the party walk south again instead of turning round
  on the spot.** Gold's icon path draws the sheet's first two 16x16 cells and
  alternates them. That is right for a cart icon, which is a 16x32 sheet
  holding exactly the two frames of one pose. It is wrong for the follower
  sheets this suite uses, which are 16x96 — six frames in the overworld order:

  ```
  0 stand south   1 stand north   2 stand side
  3 walk  south   4 walk  north   5 walk  side
  ```

  So cells 0 and 1 are the POKéMON *facing you* and then *facing away*, and
  alternating them turns it round and back forever — the flip.

  Red has had the rule for this all along: `PartyMenu.frameFor`'s fallback is
  `alt and ((ih or 0) >= 64 and 3 or 1)`, so a sheet 64 pixels or taller steps
  to cell 3 rather than cell 1. Gold's icon path never got it. It has it now,
  asking the same question of the same thing — the sheet's own height — so a
  16x32 cart icon is untouched.

  This is really an engine gap (Gold's `iconFor` should carry the rule beside
  Red's), and until it moves there it lives in the bundle runtime, where every
  Gold screen that draws an icon goes through one function.

## 1.27.2

- **"NOTHING LIVES HERE" no longer runs through the box border** (Gen1Dex
  1.11.2). On a POKéDEX AREA place with no encounters, the line was drawn at
  the x the mon *names* use — one tile further in than the box's own text,
  because a cursor normally sits in front of a name. Eighteen glyphs from
  there end past the right border, and the last one was drawn on top of it. It
  sits where the box's other text sits now, and is clipped to the same budget
  the header uses.

## 1.27.1

- **BILL'S BOX now reaches Gold's PC menu** (Gen1BillsBox 1.7.1). Reported as
  "when I go to the PC, BILL'S BOX isn't replacing BILL'S PC" — and it wasn't,
  on the one menu a Gold player presses first. Gold has *two* PC menus where
  Red has one: the "Access whose PC?" chooser and the storage verbs behind it.
  Only the second runs the `ui.pc.items` hook this mod renames through, so the
  row actually carrying the words "BILL's PC" had no seam on it and kept its
  name while every other surface said BOX. The row and the page it opens with
  are renamed now; `<PLAYER>'s PC` and `PROF.OAK's PC` keep theirs.

## 1.27.0

**The whole bundle runs on Gold, Silver and Crystal.** The manifest declares
`gen2`, and every feature in it either works there or stands down and says so.
This is the Gen 2 work that has been on the nightly channel, promoted through
each mod's own repository rather than vendored here — so a player running any
of these standalone gets it too.

### The screens

- **The #DEX** (Gen1Dex 1.11.0) — undiscovered POKéMON open, with the name,
  kind, footprint, cry and print masked to dashes and the picture left as the
  `?`; their nests show on the AREA map, which is the reason for opening the
  page at all. AREA captions name what the marks mean, read off the cart's own
  encounter tables. The entry's picture animates on Crystal, through the
  engine's own `MonAnimView`.

- **The box** (Gen1BillsBox 1.7.0) — the 5x4 grid replaces Gold's list of
  names, and takes all three of the PC's verbs at once. Free placement and the
  party's hole work as they do on Red: the arrangement lives beside the box in
  this mod's save data, one cell per POKéMON, reconciled on every read, with
  the cartridge's own list untouched.

- **The party** (Gen1Party 1.9.0) — the set's frame around the cart's own
  list, each row in its own species colours, and `SWITCH` that *carries* a
  POKéMON through the party instead of swapping two. Mail rides with it.

- **The bag** (Gen1ModernBag 1.14.0) — does less on Gold on purpose. Its PACK
  already has pockets and a remembered cursor; what lands is the item icons,
  the descriptions and search, under one live `PACK EXTRAS` row.

- **The battle** (Gen1BattleUI 1.8.0, Gen1Arena 0.24.0) — the move grid with
  type colour behind each move, a HUD that stays readable on a dark page, and
  126 Johto backdrops mapped by tileset and landmark rather than by a list of
  map ids.

- **MENU LAYOUT** (Gen1MenuManager 0.5.0) — the START menu comes back once on
  the way out of the editor rather than twice, and a Gen 2-only `ROW HINTS`
  row.

### The theme, and three white boxes

- **`runtime/theme2.lua`** — Gold's furniture is not Red's, so DARK and LIGHT
  are a separate file rather than four numbers swapped. `runtime/choicebox2.lua`
  handles the one piece of Gold's chrome that paints like a Gen 1 screen.

- **`runtime/cutout2.lua`** — Gold ships full-colour art with a white field
  baked into the pixels, drawn raw because there is no palette to remap it
  through. Red paints a page under its box; Gold takes the box away. The
  trainer card's portrait, its eight gym leaders, the #DEX's picture and the
  SUMMARY's are each cut out of their square.

- **The words on the SUMMARY's coloured pages** are black ink on the page
  rather than white ink in a black box.

- **`runtime/icons2.lua`** — a party icon carrying colours of its own keeps
  them instead of being read as four shades, and only the icon under the cursor
  walks.


## 1.26.5

- **The party row a message box cuts through keeps its colours**
  (Gen1Party 1.8.2). 1.25.0 dropped an icon's matte and its true-colour mark
  for the whole 16x16 cell as soon as the box reached any part of it — and the
  box's top edge does not land on a row boundary. The header moves every row
  down 24, so a box at `y=96` runs *through* slot 5 (88..104) rather than
  covering it, and the half still on the page had no mark on it. An unmarked
  icon is read as four shades: one picture going grey while the four above it
  stayed in colour. Only the covered part lets go now. Same cut Gen1ModernBag
  makes sideways in 1.13.1, turned ninety degrees: a box edge here is a
  horizontal, so it clips the height.

- **`BUY` and `SELL` name themselves in the header.** Same empty box the item
  PC had, and the same cause — `ShopMenu` opens both lists with
  `ListMenu.new(game, nil, ...)` — but at a mart the money on the right always
  filled the space, so it read as a design choice rather than a gap.

  The two need telling apart to be named, and the engine names neither, so it
  comes off what they do: `onSelectKey` is the sell list's and only the sell
  list's — SELECT picks a row up and a second SELECT swaps the two, which is
  the bag being reordered. There is nothing to reorder in a shop's stock.
  Behaviour rather than content, because a row's `price` would have said the
  same thing right up until an empty sell list came up with only its `CANCEL`
  row on it.

## 1.26.4

The item PC's three screens — `WITHDRAW ITEM`, `DEPOSIT ITEM`, `TOSS ITEM` —
redrawn properly. Gen1ItemInfo takes these lists over and paints a page of its
own, and three things about that were wrong at once.

- **The header box came up empty.** `C.header` prints `list.title`, and the
  engine passes **nil** for it: `PlayerPC` opens all three lists with
  `ListMenu.new(game, nil, ...)` and `ShopMenu` does the same for `BUY` and
  `SELL`. Nobody saw it at a mart, where the header still carries the money on
  the right; at a PC it was a border with nothing in it. The name lives with
  the kind now, word for word off the PC menu's own rows, so the header says
  which of those four you are standing in.

- **The white plate behind the count, and the white band under the list, in
  `DARK`.** These lists are opened with `messageBox = true`, which
  `ListMenu.new` reads as `itemBox`: `isOpaque = false` and
  `sgbPalettes = false`. Both are true of the partial window the *engine*
  draws, with the map showing round it. Neither is true of this one, which
  opens with a fill of the whole 160x144.

  Leaving those two flags alone said the opposite to everything that reads
  them. The stack went on drawing the map underneath a screen that covers it,
  and 1.26.2 — which stopped counting an item box as a page, correctly,
  because the bag's really is a box on somebody else's screen — then themed
  the boxes here and left the cleared page between them white. The screen says
  what it is now, and is themed as the page it draws.

- **`CANCEL` is gone from all three.** The row is the `$ff` terminator, and it
  stopped earning its place the moment `home/list_menu.asm` watched `PAD_B` as
  well as `PAD_A`: the engine's own `leftOnCancel` does nothing but
  `list:close()`, which is what B does a line later in `ListMenu:update`. On a
  PC holding three things the row was a quarter of the list saying what the
  button already does. The mart keeps its `CANCEL` — leaving a shop through
  the list is how the counter works.

## 1.26.3

- **The white hairline down the right of every item icon, and of every
  coloured move type, is gone.** It is the seam a raw-blitted rectangle leaves
  along its own edge: `Renderer:blitCanvas` scissors each zone and rounds
  outward, so on a fractional-DPI display — a phone — the true-colour re-blit
  bleeds a sliver of whatever the canvas holds just outside the mark. Inside a
  box that is the box's own white **paper**, which on a dark screen is a white
  line beside the art.

  The ring `DARK` paints round a mark is what hides it, and it was asked the
  wrong question: "is this frame a page". A page is only one of the two ways
  to have something shaded under the art. The other is a **panel** — on a
  frame that is not a page every box drawn on it is themed, and a battle's
  move box and the bag's item window over a fight are both panels. The art
  inside one has the same seam for the same reason.

  So the ring now goes wherever the art is standing on something the theme
  shades. That restores what the bag had before 1.26.2 made its window a
  panel, and fixes the same hairline beside the coloured move type in every
  battle, where there had never been a page to turn it on.

  Containment in a box, not overlap: art on a screen the theme leaves alone —
  the intro's portraits on white paper, a character on the map — is inside no
  box and still gets no ring, which is the black box round Oak that the gate
  was put there for.

## 1.26.2

- **Opening the bag in a battle no longer turns the fight black and white** —
  for real this time. 1.26.1 went at a case that does not happen: it made a
  page leave a `colors = false` list alone, and a classic battle does not hand
  the theme one. `BattleState:sgbPalettes` returns **nil** for every layout but
  the wide one, and an empty zone list is the engine's own "blit this frame in
  the colours it was drawn in" (`Renderer:blitCanvas` — no zones, no shader).
  The theme was synthesising a whole-screen page over exactly that, and the
  backdrop and the POKeMON went through four greys.

  The real fault was one level up, in what counts as a page. `src.ui.ListMenu`
  is in `Theme.PAGES` and belongs there — the shop's list, the item PC's and
  the prize counter's are each a screen of their own. The **bag's** is not, and
  `ListMenu` says so itself when `itemBox` is set: `isOpaque = false`, so what
  is behind it is still on screen, and `sgbPalettes = false`, so it brought no
  palette and the one already up stays. Together those describe a box on
  somebody else's screen — a panel, the same thing the `START` menu is on the
  map.

  So the page walk steps over it now and carries on down to whatever really
  owns the frame. Nothing is lost by it: the bag's own windows are themed as
  panels either way, which is how the `START` menu over the map has always been
  done, and the battle — or the map — behind keeps its colours.

  `tests/battletheme_test.lua` runs the real shape now: a `ListMenu` with
  `itemBox` over a battle that declares no zones. It fails against 1.26.1.

- **Item icons stop going greyscale when a pop-up opens over them**
  (Gen1ModernBag 1.13.1, mirrored into Gen1ItemInfo's copy of `icons.lua`).
  1.25.0 had an icon drop its matte and its true-colour mark for the whole
  16x16 cell as soon as a box touched any of it, and these boxes are anchored
  to the right edge at whatever width their longest row needs — so one that
  reaches into the icon column usually stops part-way across it, and the strip
  still showing beside it was left unmarked and read through the page's
  shades. Only the covered part lets go now; the slab still on the page is
  drawn through a quad that stops where the box starts, and keeps its colours.

## 1.26.1

- **Opening the bag in a battle no longer turns the fight black and white.**
  `colors = false` is the true-colour opt-out — a raw blit, so the pixels
  underneath reach the screen untouched. A battle declares one, and that is how
  its backdrop and its POKeMON keep their colours.

  A `ListMenu` has no palettes of its own, so the zone list handed to the theme
  while the bag is open still belongs to the fight underneath. The theme was
  synthesising a whole-screen page over it, throwing that raw list away and
  reading the battle through four greys.

  A page that brought no palettes of its own now leaves a raw list alone. Its
  own boxes are themed as panels either way, which is what makes the item list
  and the `FIGHT` grid dark while the fight behind them keeps its colours.

  Long-standing, not new — the same zones come out of 1.23.0, 1.24.0, 1.24.1
  and 1.26.0. It shows up now because opening the bag mid-battle is the case
  nobody had looked at.


## 1.26.0

- **The evolution screen goes dark, instead of putting a black ring round the
  POKeMON.** Same treatment Oak's speech got in 1.24.0: it owns the frame and
  draws a picture on it, so the old rule left it white — and `DARK` painted its
  seam-guard ring round the sprite on a white page, which is the only thing you
  could see.

  It is a themed page now, so the background is black, and the matte paints the
  page colour under the sprite's mark so the raw re-blit stops bringing the old
  white page back inside it.

  One wrinkle it exposed: the matte is re-laid after the screen's own page
  fill, and that test asked for a **160x144** fill. `EvolutionState:draw` opens
  with **160x96** — rows 0 to 11, the picture area — which wipes the matte just
  as completely and did not match. The test now asks whether a fill covered the
  matte, not whether it covered the screen.


## 1.25.0

Re-pinned to **Gen1ModernBag 1.13.0**.

- **Bag icons stop punching through the pop-up on top of them.** Open `SORT`,
  the item actions or the TM/HM list and the icons underneath came back over
  the box, each carrying its own dark cell with it.

  A marked rectangle re-blits **raw** once the pass composes — after
  everything drawn over it in the meantime. The bag keeps drawing its rows
  while a menu is open on them, so a marked icon under that menu reappears on
  top of it. Draw order cannot reach it.

  An icon a pop-up covers now drops its mark, and its matte with it. They go
  as a pair: a matte with no mark is a dark rectangle the palette pass reads
  as the page's ink, which is a hole where the icon was. The party list has
  made the same pairing since Gen1Party 1.8.1.

  `Gen1ItemInfo` carries its own copy of `icons.lua` and gets the same change,
  as that file's header asks.


## 1.24.1

- **Battles are dark again.** 1.24.0 turned every battle's command boxes white
  in `DARK`. Recording *where* the true-colour art is, and painting a
  one-pixel ring round it, happen at the same call site — and 1.24.0 put them
  behind the same condition, so gating the ring also stopped the recording.

  The list is what becomes the frame's `ART_PAGE` zone, and a screen needs
  that zone whether or not it is a page. A battle is exactly that case: it
  owns the frame, is deliberately not a page, and is full of marked art. It
  lost its art zone and came back unthemed.

  The two are separate now. Every mark is recorded; the ring is painted only
  where there is a shaded page to hide a seam against, which is what 1.24.0
  was for. `tests/arttrack_test.lua` holds them apart and fails against 1.24.0
  on the battle case.


## 1.24.0

- **Oak's speech is dark, and its portraits have lost their white boxes.** The
  whole intro stayed white through `DARK` — the first thing a new game shows,
  and the one screen the theme never reached. Three things had to be true at
  once, and each of them was a release on the nightly channel.

  **It is a page now.** It was left out on purpose and the rule was right:
  `OakSpeech:sgbPalettes` returns `wholeNamed "MEWMON"`, so it owns the frame
  and draws pictures on it, which is the definition of a screen the theme
  keeps away from. It is a page anyway, because a white intro is the one place
  `DARK` stopped. Reversing it is safe precisely because the pictures on it are
  already exempt: a full-colour portrait is `trueColor` and the engine marks
  it, so the shade pass never touches it.

  **`runtime/matte.lua` covers it.** A marked rectangle re-blits RAW, so the
  white the screen cleared to comes back inside it however dark the page
  around it goes. The matte paints the page colour under the mark. Oak's
  speech was not in that list, and it is the odd one — it is not a page in its
  own right, so the matte is gated on there being a themed page on the frame
  at all. Without that gate the fix would paint a BLACK box onto a white
  screen, which is the same bug pointing the other way.

  **And the matte survives the screen's own page fill.** `Matte.wrap` paints
  before the real draw, which is right for a screen handed a page the engine
  cleared. `OakSpeech:draw` opens with a 160x144 white fill of its own, so the
  matte went down and was erased before the portrait landed on it. It is now
  laid a second time the moment that fill lands. This file's header already
  named the trap — it is why the title screen is done the other way round —
  and this is the general case it was missing.

- **No black ring round a portrait on a screen the theme leaves alone.** A
  skirt hides the seam where a raw-blitted mark meets a shaded page. Where
  there is no shaded page there is no seam, and the ring becomes the only
  thing on screen. It now asks whether there is a themed page, read live off
  the stack — a mark happens while the frame is still drawing, and
  `render.zones` does not run until every state has drawn.


## 1.23.0

- **Voxel support, and it is a work in progress.** It works best with **potato
  voxel** right now. The other forks — Battle Art Voxel, Dramatic Shape and its
  variants, and Dramaless Shape — run on the same code path and should work,
  but are less proven. No voxel mod is required: with none installed, nothing
  about the bundle changes.

  `runtime/voxel.lua` resolves which fork is present, once for the whole
  bundle, and hands it to every feature through `mod.voxel`. Three features ask
  — the XP bar, the battle overlays and the follower — and a fourth fork
  appearing must not mean finding three id lists. Features check it for nil:
  absent is the ordinary case.

- **The XP bar draws on a voxel mod's battle again**, following the HUDs onto
  the fork's world canvas when the fork says it moved them, and taking the
  classic path in every other case. See Gen1BattleUI 1.7.0.

- **`ARENA` stands down while a voxel mod is drawing the battle.** Its backdrop
  is for a battle over white paper; behind a diorama it is a second background
  competing with the first. See Gen1Arena 0.23.0.

- **No inverted square behind the party sprites** under the message box you get
  when picking the POKeMON you are already using. See Gen1Party 1.8.1.

- **`DARK` no longer themes a wide battle as a page.** `isWhole` served two
  callers with different tolerances: `pageZones`, reading a page's own list,
  and `basePage`, which *guesses* whether a stack frame is a page at all.
  Widening it for the offset layout let `basePage` accept a battle's 160-wide
  greys band and theme the fight — everything black, no move menu. The loose
  match is now `wholeAt` and serves `pageZones` only.

- **`tools/check.py` gained two guards**, both for faults that shipped. A local
  read above its `local` is a global read, nil at run time, and compiles
  perfectly; that took the whole battle UI down once. And `maintained/` is now
  compared byte for byte against its copy in `modules/`, because a fix typed
  into one and not the other passes every other check in the file.


## 1.22.4

- **The pale box with the black ring, round the character on the way into a
  battle.** `ADVANCED` + `DARK`, and only while the wipe runs.

  Four releases went after this and all four went after the wrong mark. The one
  that draws it is the engine's own: `SpriteRenderer:draw` reports a trueColor
  rect for every sprite whose art is full colour — the whole 16-wide cell,
  transparent pixels and all — in whichever pass happens to be current. On the
  map that is the world pass and the rect is doing its job.

  The battle transition is a state on the stack, so it draws under the **UI**
  pass, and what it draws is the whole overworld, sprites included, onto the UI
  canvas. Every character on screen reports its cell into the UI list from
  inside the wipe, and two things then happen to a rectangle that were never
  meant for a sprite: the renderer splices it onto the UI zone list and
  re-blits the cell raw, so the map showing through the sprite's transparent
  pixels keeps its DMG shades while the map around it is colourised — the pale
  square — and this theme paints its one-pixel ring round the edge of it — the
  black outline.

  No gate inside a mod on that mod's own call could ever have reached it. It is
  gated here instead, where every mark passes through: a sprite cell reported
  outside the world pass is dropped before the engine sees it. The sprite goes
  through the palette pass for the second the wipe lasts, like the map it is
  standing on; nothing changes on the map itself, where the pass *is* the world
  pass and the mark goes through untouched.

## 1.22.3

- **The black box around the overworld character on the way into a battle.**
  `DARK` only, which is the only theme that paints a skirt at all.

  A true-colour mark gets a one-pixel black skirt so the raw art and the shaded
  page agree at the seam. The wrapper that paints it decided for itself whether
  a mark deserved one, by asking whether the **world** pass was running — the
  world blits raw, has no seam to hide, and a skirt there is a black ring drawn
  round a character on a lit map. That test was right about the world and blind
  to a third case: with *no* pass current, `markTrueColor` drops the mark
  entirely, and "not the world" is true of no-pass too. So the skirt was
  painted around a mark the engine had thrown away — a black box with nothing
  inside it to be the reason for one.

  The wrapper no longer decides. It calls the engine first and skirts a rect
  only if the engine kept one, and skirts **the rect the engine kept** rather
  than the one passed in — a UI-pass mark is shifted by `markOffsetX` on the
  way in, so the skirt was being painted at the unshifted x on any wide layout.

## 1.22.2

Carries **Gen1BattleUI 1.6.1**.

- **The XP bar no longer shows through the level-up pop-up.** `battle.overlay`
  fires whenever the battle draws, and the battle keeps drawing while another
  state is on top of it — which is how the level-up stat window appears over
  the fight at all. The wide layout's bar marks its fill `trueColor`, and a
  `trueColor` rectangle re-blits its region raw once the pass is composed, so
  that strip came back over the window after the window had covered it. The bar
  stands down while anything is standing on the battle.

## 1.22.1

**`DIAGNOSTIC` and `FIELD TEST` are behind the developer flag again.** 1.22.0
was assembled from the nightly channel's fork, and that fork flips Gen1Arena's
`local DEV = mod.developer == true` to `local DEV = true` on purpose — the
nightly *is* the developer build, and those rows exist to be reachable from its
test bench. The flip came across with everything else, so 1.22.0 put two
debug rows on the arena menu of every stable install. It should not have, and
the gate is back.

Everything 1.22.0 carried as an overlay now comes from the mod that owns it,
each of which has cut a release of its own:

| | |
|---|---|
| Gen1Dex | 1.9.0 → **1.10.0** |
| Gen1Arena | 0.21.0 → **0.22.0** |
| Gen1ModernBag | 1.11.1 → **1.12.0** |
| Gen1BattleUI | 1.5.2 → **1.6.0** |
| Gen1BillsBox | 1.5.0 → **1.6.0** |
| Gen1Party | 1.7.0 → **1.8.0** |
| Gen1MenuManager | 0.3.2 → **0.4.0** |

`overlays/` is empty again, which is the state it is meant to be in. Nothing a
player sees changes except the two rows above: `modules/` is byte-identical to
1.22.0 apart from that gate, Bill's PC clamp being split out as an export, and
MENU LAYOUT publishing its contexts.

A standalone install of any of those seven now gets the fixes too, which it
did not while they lived here.

## 1.22.0

Everything the nightly channel built since 1.21.0, in one release. The channel
cut 109 builds getting here; this is what survived them.

**`UI THEME` is a row on the game's own `OPTION` screen: `LIGHT`, `DARK` or
`COLORFUL`.** Every page this suite draws is black and white, and a theme swaps
the four colours the SGB pass gives a zone rather than redrawing anything — so
`DARK` is the page reversed, paper for ink, and `COLORFUL` tints each page by
what the screen is. Nothing is repainted, nothing is re-baked, and a screen
that draws itself correctly in `LIGHT` is correct in `DARK` for free.

The reach is the whole suite and the game underneath it: the `START` menu, the
bag's windows, the `CONTINUE` menu into its corners, dialogue over the map with
the `YES`/`NO` beside it, the location banner, the town map, the save dialog,
the battle menus. A screen's own zones splice in above the page and below its
own, so a screen that wants a colour still gets it — the battle keeps its
colours in `DARK`, and a box over a battle no longer repaints the battle.

`COLORFUL` is work in progress and the row says so.

**`INSPECT` on the town map: stand on a place and ask what lives in it.** `A` on
a location opens a small menu — `INSPECT`, and `FLY` when there is somewhere
under the cursor to fly to. `INSPECT` lists what lives there, richest share
first, read off the live encounter tables rather than a table of its own, with
the same rarity cuts the `AREA` strip uses. `A` on a row opens that POKéMON's
`AREA` map.

All three maps answer `A` that way — the one from the `BAG`, the one `FLY`
opens, and the `AREA` screen. And all three steer by direction: the cursor
walks Kanto with the d-pad instead of walking the story's visit order, which is
what `UP` and `DOWN` used to mean on a map.

**The dex stops handing over names you have not earned.** A caught BULBASAUR
printed `EVOLVES / LEVEL 16 / IVYSAUR`, which gives away the next two names of
every line in the game. An `AREA` screen opened on something undiscovered
printed its name twice — once in the header, once in the caption under the map
(`EVOLVE SQUIRTLE AT LV16` for a WARTORTLE you met in the wild without ever
meeting a SQUIRTLE). Every one of those goes through one predicate now and
prints `?????` until you have met it. The row still says HOW and WHEN; it is
the name that is withheld, not the answer.

**`ITEM INFO` reaches the mart.** `BUY` and `SELL` had no descriptions, no icons
and no ball column — the feature claimed lists by their title, and a mart list
has none. It claims them by the shape of the screen instead.

**Item icons sit on paper of their own shape.** They are pictures drawn *on*
paper, not on a white square: all 106 are baked by growing the line work and
flooding what the outside cannot reach, so an icon keeps its own outline
against any page. In `DARK` they used to come out as coloured blobs.

**`ELEVATOR PANEL`.** The lift's `WHICH FLOOR?` full-screen list becomes a
menu the size of the choices in it.

Smaller things, each of which was somebody noticing:

- Bill's PC measured a colour icon's width by its height, so wide sprites were
  clipped to a square.
- `EDGE TO EDGE` stopped smearing the bars around a wide battle.
- The party screen gets a band and a card per POKéMON.
- The dex list's caught balls sat on the box's border; so did `INSPECT`'s last
  row, and its header ran through its own frame.
- `INSPECT` never said there was more of the list below. Six rows fill the box
  exactly, and a seventh was off the bottom with nothing on screen to say so.
- Party rows were one tile apart where everything else in the game is two.
- The level-up stat box came up over a blank text box.
- The location banner no longer flashes white on its way out.
- The editor's `SELECT MENU` page is only there when there is a `SELECT` menu
  to arrange.
- Choices ran from the top, so the slack fell at the bottom.
- The title screen's logo, figure, POKé BALL and mon each keep their own white
  padding, and the copyright row underneath is not covered by it.

**The release is smaller.** Tests, tools, sources and the changelog no longer
ride inside the mod a player installs.

## 1.21.0

**`PLAYER` is a row at the top of the menu.** Wild Green's player recolour is
the reason the cart is called what it is, and reaching it read
`WILD GREEN > OTHER MODS > MAKE IT GREEN > PLAYER` — three doors deep, behind
the repository's name rather than the setting's. It is now
`WILD GREEN > PLAYER`, first in the list, above the cards and above the
manager. `OTHER MODS` goes back to meaning what a player installed themselves.

The mechanism is `spec.adopted`: mods the cart pins that the suite gives a door
of their own, named for what the settings are. Both halves declare the same
list, for the same reason both declare the same cards — either can end up
hosting the merged menu.

## 1.20.1

**Pokemon evolve again.** With the bundle installed, nothing ever did — not
the starter at level 16, not anything else — and there was nothing on screen
to say why.

BLACK OUTRO fades the battle out by wrapping the one place a battle ends,
`BattleState:finish`. But the engine calls that more than once: a battle that
levelled somebody hands the battle screen to the evolutions and *returns*,
coming back through `finish` a second time once they have played
(`end_of_battle.asm:42-45`). The fade took that first call for the ending. It
ran the engine's finish at its own midpoint, at full black — so the evolution
started behind the black — then, finding the battle still up because that call
had not left, popped what was on top of it and finished the battle for real.
What it popped was the evolution.

The hand-off is a false start, the same as the PAY DAY pickup the fade already
steps aside for. It steps aside for this one now, so the evolution plays on the
battle screen where the ROM puts it and the fade takes the call that actually
leaves. `tests/battleoutro_test.lua` stands both calls up and holds it there.

## 1.20.0

**Your settings survive a reboot again.** Wild Green is a sealed cart, and a
sealed cart's per-mod options are not the player's: the loader rebuilds them on
every boot out of what the cart pins and discards the stored values. Unsealing
is not the answer — online play requires the seal — so the bundle remembers
what you chose in its own cache, which that merge does not touch, and puts it
back as it installs, before anything reads it.

It restores into the same table the mod manager reads, so the manager, this
suite's menu and the mods themselves cannot disagree. Nothing touches the cart
file, which is what online matches on.

## 1.19.2

**Three things the layout editor drew that were not true** (Gen1MenuManager
0.3.2).

Its empty page ran off its own box — `NOTHING TO ARRANGE` is exactly eighteen
glyphs and the interior is eighteen tiles, so starting it a column in put the
last two on the border. Its title carried `<` and `>`, which are not in the
Game Boy font, so they drew as nothing and only pushed the title right; the
page count (`1/3`) says the same thing in glyphs the font has. And a row the
menu is not offering read `ON`, when switching it on cannot put it there —
those read `----` now, the same as a pin you have not unlocked.

## 1.19.1

**The layout editor drew a hint over its own frame** (Gen1MenuManager 0.3.1).
1.19.0 put the `< >:MENU` hint on the row below the existing one — which is the
box's bottom border, not an interior row — so it smeared across the frame. The
arrows are on the title now: `< START MENU >`.

## 1.19.0

**`A` on the AREA map flies you there** (Gen1Dex 1.9.0). The AREA screen *is*
the town map: if the party can `FLY` and the cursor is over somewhere flyable,
closing it to open the START menu and pick `FLY` to reach the same picture
again is the screen being pedantic about which door you came in by. With the
hint down, `A` over a flyable town is the flight.

Which towns qualify is the game's own rule — visited, has a fly warp, is a fly
town — so a town this says yes to is one the `FLY` screen would have offered.
No `FLY` in the party, indoors, the cursor on somewhere unflyable: any of them
and `A` closes the screen the way it always did. New row: `FLY FROM AREA`.

**And the menu editor walks between three menus** (Gen1MenuManager 0.3.0). The
overworld `SELECT` field menu can be arranged now, alongside the START and PC
menus; `LEFT` and `RIGHT` step between them in the editor.

## 1.18.0

**FLY is a map, not a list drawn on a map** (Gen1Dex 1.8.0).

The FLY screen already shows the whole of Kanto with a bird on the town you
have selected — and then walked that selection with `UP` and `DOWN` through the
fly order. The picture said "pick a place"; the controls said "scroll".

It is steered by direction now, like the other two town maps. Open the map,
move to the town you want, press `A` to go there.

Which towns are reachable does not change: that set is the game's own, already
narrowed to the towns you have visited, so everywhere the cursor can reach is
somewhere `A` can take you.

## 1.17.0

**The town map moves by direction, not by the story's visit order**
(Gen1Dex 1.7.0).

`UP` and `DOWN` fell back to the engine's list walk whenever there was nothing
in the direction pressed — so a press off any edge of Kanto, and there are four
edges' worth of those, jumped the cursor to wherever the **cursor order** went
next. That order is the order the towns come up in the story, not where they
are, so the cursor leapt across the map for reasons nothing on screen could
explain. That is what reads as the map cycling a list: for those presses it
was. A key with nothing in front of it now leaves the cursor where it is.

**And the map you open from the bag is steered the same way.** Same screen,
same picture, and until now a different d-pad: the engine walks its cursor
along the visit order with `UP` and `DOWN` and ignores `LEFT` and `RIGHT`
entirely. One map should navigate one way however it was opened.

Only the d-pad. `B` still closes both, the banner is still the engine's, and
`FLY` is left alone — its cursor cycles the visited destinations in fly order
and `A` flies to the one it is on, so direction is not what that d-pad means.

## 1.16.1

**The AREA screen ends on the map** (Gen1Dex 1.6.2).

1.16.0 hid the `AREA UNKNOWN` slab while the hint strip was up and put it back
when `A` dismissed the strip. That was backwards: dismissing the strip is a
request to *see the map*, and a slab across the middle is the one thing that
request cannot have. The route is `DEX`, then `<NAME> UNKNOWN`, then the map —
and the map is where it ends. The slab is gone from every frame of that screen
now.

**And your marker is on it.** The player marker lives in the same branch the
slab was the other half of: with no nests to mark, vanilla puts the slab up
*instead* of marking where you are standing. That trade made sense while the
slab covered the map; with it gone the screen is a plain town map, and a plain
town map has you on it.

Also narrows the stand-in that hides the slab so it catches the slab and only
the slab — it was matching on screen position alone, which was a net over every
path the engine's draw can take.

## 1.16.0

**The `AREA UNKNOWN` slab is gone from the AREA screen** (Gen1Dex 1.6.0).

With no nests to mark, vanilla puts a 17x4 box across the middle of the map.
On this screen that was the third thing saying so at once: the header above it
already reads `<NAME> UNKNOWN`, and the strip below carries the half worth
reading — `EVOLVE CHARMELEON AT LV36`, or whichever answer the species has. So
a screen that *has* an answer was covering half its own map to say it has none.

Only while the strip is up. `A` puts the hint away for a look at the bare map,
and with the strip gone that box is the only thing left saying why the map is
empty — so there it stays, and `START` brings both back together.

## 1.15.1

**The Pokédex side menu has a box again** (Gen1Dex 1.5.3). A on a POKéMON you
had met came up as four bare words -- `DATA`, `CRY`, `AREA` -- floating over
the list, with `QUIT` printed across the SEEN and OWN counts and past the
bottom of the screen. A on one you had *not* met opened a properly boxed
two-row menu, which is what made this look like the discovered entries were
the broken ones.

Both were the same omission. The vanilla dex prints those four labels
permanently into the block down the right of its screen, so the engine's side
menu draws the labels and the cursor and nothing else -- there is already a
block under them. This list has no such block: the right of the screen is
where the names run, and SEEN / OWN moved into a footer box.

The engine's menu is now taken and put in a box of the mod's own, bottom
aligned on the last row of the list. Nothing about what a press does changes:
the rows are the engine's own, not copies of them. The row the menu was opened
on also reads as hollow underneath it now, the way the vanilla list draws it.

## 1.15.0

**`OPTIONS > MODS` is now `OPTIONS > WILD GREEN`.** The suite's door used to
sit next to the engine's `MODS` row; it takes that row's place instead.

Two rows on one screen that both mean "the mods" is a choice the player has no
way to make. `MODS` opens a list of installed zips, which is the answer to a
question almost nobody is asking: with this suite installed, nearly everything
behind it is this suite's, and what they came for is a setting. So the door
takes the slot, named after the cart when a cart is running -- `WILD GREEN` --
and after the bundle when one half is installed on its own.

`START > MODS` follows it. The entry keeps its name and its place in the menu
and lands on the same screens, so the route somebody already knows still works
and no longer arrives somewhere different from the one on `OPTIONS`.

The mod manager is not lost, it is one press further in: `MOD MANAGER` is a row
of its own at the bottom of the suite menu, reading how many mods are
installed. Turning mods on and off was always a trip past the settings, and now
it is. `tools/check.py` fails the build if the door takes the `MODS` row
without that row being there to catch it.

**The folder cards say what is on them.** `OUT IN THE WORLD`, `YOUR POKEMON`,
`BATTLES`, `SAVING & SOUND` and `MOD SETUP` are now `GENERAL`, `POKEMON`,
`BATTLE`, `ITEMS`, `SAVE` and `INTERFACE`. A card is a signpost, and a signpost
that has been written to sound like something is one the player has to read
twice: somebody looking for the battle settings should find a card called
`BATTLE`, not work out which invented phrase covers battles.

Both halves declare the same six cards in the same order, because either half
can end up hosting the merged menu; the suites on both sides check that.
Nothing moved that a setting depends on -- the option keys are unchanged, so
every switch keeps the value it had.

## 1.14.1

**The white box behind a battler is gone** (Gen1Arena 0.21.0), and it was two
bugs standing on top of each other.

The first: the scratch canvas `MON PAPER` measures a sprite in takes the
window's DPI scale unless it is told not to. On a phone that is 3, so a 56x56
request is a 168x168 canvas with the sprite in it three times the size — and
the measurement then read the sprite's own 56x56 out of that, which is its
top-left *eighteen* pixels, magnified. A corner has few enough colours to look
like four-shade art and is empty enough to look eaten, so both of the tests
that decide whether a sprite needs paper passed, and the paper went down in a
box measured off a corner. On the enemy side that is 14x24 hard against the
right edge of the pic, which is exactly what the screenshot showed. At DPI
scale 1 none of it happens, which is why it shipped twice.

The second: the test for "this sprite lost something" was how much of its
bounding box is not ink, which reads an awkward *shape* as a damaged one. A
Crystal Koffing is solid on all nine of its frames, but the three that put its
gas plume out measure 0.51 empty against 0.26 for the other six — so a healthy
sprite crossed the line three times per animation cycle and the paper blinked
on and off behind it. What the paper is for is a window *through* the mon, so
that is what is measured now, and every frame of that Koffing scores 0.00 to
0.05 by it.

## 1.14.0

**Everything the suite can change is now one row on the game's own OPTION
screen**, nested in folder cards, and the other half of the suite's settings
are on it too.

Everything was reachable before this and almost none of it was findable. The
bundle deliberately put no row on the OPTION screen -- the reasoning was that a
mod's settings live under `MODS` -- so the Pokedex's own settings were at
`MODS > GEN1WILD UI > OPTIONS > POKEDEX`: three screens deep, behind a name
that is a repository rather than a thing, and with a fifty-fifty guess about
which half of the suite owned them. Installing both halves gave you two
separate lists to guess between.

### The door

One row on the `OPTION` screen, next to `MODS`. It is named after the cart when
a cart is running -- `WILD GREEN`, which is what was installed and what the
launcher calls it -- and after this bundle when one half is installed on its
own, where calling it `WILD GREEN` would be naming something that is not there.

Both halves add that row under one shared id, so the first one there wins and
the second finds it already present: one door, not two identical ones. The
`MODS > GEN1WILD UI > OPTIONS` route still lands on the same screens for anyone
who learned it.

### The cards

Behind the door are folder cards -- which is how the game's own OPTION screen
has nested since it grew `SPEED`, `VIDEO` and `AUDIO` pages. Each says how many
of its rows are on.

| Card | Rows |
| --- | --- |
| `OUT IN THE WORLD` | `ELEVATOR PANEL`, and Gen1WildQOL's `SPRINT`, `EASY HM USE`, `AREA BANNER` |
| `YOUR POKEMON` | `POKEDEX`, `POKEMON BOX`, `PARTY MENU`, and Gen1WildQOL's `FOLLOWERS`, `REMEMBER MOVES`, `ALL 151` |
| `BATTLES` | `BACKDROPS`, `BATTLE INTRO`, `BATTLE MENUS`, and Gen1WildQOL's `EXP SHARE`, `CAUGHT MARKER` |
| `ITEMS AND BAG` | `BAG`, `ITEM INFO` |
| `SAVING AND SOUND` | Gen1WildQOL's `AUTO SAVE`, `AUTO CONTINUE`, `SOUND` |
| `MOD SETUP` | `MENU LAYOUT`, `MOD MANAGER` |
| `OTHER MODS` | every other loaded mod that has settings |

Four rows fit on a screen, which is the point of the exercise: eleven features
flat was three screenfuls of scrolling to reach one row, and six cards is one
and a half with three or four rows behind each.

### Both halves, one menu

Gen1WildQOL and Gen1WildUI are one suite split in two for the index's sake, and
that split was leaking into the menu. Each bundle now publishes a description
of its own menu and draws the other's rows beside its own, delegating the
switch to the bundle that owns it and opening that bundle's own settings screen
on `A`. **Whichever half you open, you see the whole suite.**

With one half installed the lookup finds nothing and the menu is that half's
own, exactly as before. A sibling released before this exists is also a miss,
so the two can be updated in either order.

### The rest of what is installed

The last card is every other mod that is loaded and has settings of its own --
the rest of what a cart pins, plus anything installed by hand. Those rows are
built from the schema the mod registered, and written back through the same
tables and the same `mod.options_changed` event the mod manager uses, so a row
set here and a row set there are the same row.

### `BACKDROPS` came forward

**Gen1Arena 0.20.2.** `MON PAPER` was turning pale battle sprites into a white
box. It reads a sprite's pixels by drawing it into a scratch canvas, and it was
doing that from inside the battle's own draw -- under the battle's transform,
its scissor and its scale -- so the sprite landed off the canvas entirely. What
came back was a nearly empty image, which passed both of the tests meant to
catch bad art: few enough colours to look like flat paper, and hollow enough to
look like line art. The read resets the transform and the scissor now, and its
tests model the battle transform so a read that forgets it fails there.

## 1.13.0

Three bundled mods come forward, two of them with bugs you could see.

- **`POKéDEX` to 1.5.2 — the starter you could not pick.** Oak's lab shows the
  dex entry for a starter *before* it asks whether you want it, and the script
  blocks until that screen closes itself. The entry's A key advanced DEX →
  STATS → MOVES and round to DEX again, forever, so a player pressing A at the
  CHARMANDER they had just been offered got a third page and then the first one
  back, and nothing ever asked them anything. A now walks the entry once and
  leaves it. The Safari Zone's signs and the S.S. Anne's Snorlax had the same
  problem.

  It also fixes a crash: the `AREA` map's cursor called a `moveGrid` on the
  engine's town map that no version of it has ever had, so the first d-pad
  press there took the game down. That feature had never worked.

- **`BACKDROPS` to 0.20.1 — some POKéMON went invisible in battle.** Gen 1 pics
  are matted by flooding white in from the edge of the image, and the flood
  stops only at ink, so wherever a POKéMON's own white reaches the edge it
  pours into the body and hollows it out. Against the white field that is
  invisible; against a backdrop it is a window, and a pale POKéMON — Mew's back
  pic keeps 145 of the 400 pixels in its own bounding box — read as a bare
  outline with the scenery showing through it. The new `MON PAPER` row lays the
  field shade back under any pic that actually lost something. A sprite mod's
  true-colour replacement art carries its own alpha and is left alone, so a
  Crystal front and a vanilla back in the same battle are each handled
  correctly.

  `DIAGNOSTIC` and `FIELD TEST` are developer-only rows now. They are
  maintenance tools, and the second paints the battlefield flat magenta with
  nothing on the row to say so.

- **`BAG` to 1.11.1 — the settings are in the game's voice.** `Opening
  Pocket`, `Hold Scroll Speed` and `Item Icons` were the only rows in the suite
  written in Title Case. They are capitals now, values with them, and the
  pocket names match the tabs they select. Display text only; no stored setting
  moves.

## 1.12.0

**A rule between the item icons and the names, and room either side of it.**

An icon sat flush against the first letter of the word beside it, which made
the picture read as part of the name rather than as its own column. There is a
tile of air between them now, with a one-pixel black rule down the middle of
it: three pixels clear of the icon, four clear of the word.

The rule is drawn a row at a time, the full height of a row, so consecutive
rows join into one continuous line and the line stops where the list does — a
mart shelf of two items gets two rows of rule, not a rule down an empty
half-screen. Every row gets one, `CANCEL` included: it divides two columns
rather than decorating an item, and a rule with gaps in it where a row happens
to have no picture reads as damage.

The mart's and the item PC's lists already had that tile — the icon sits at
x = 16 and the name at x = 40 — so there the rule is all that is new. `BAG`
follows Gen1ModernBag to 1.11.0, where the bag's window grows a second tile at
the left to make the same room: tiles 2,2–19,12 rather than 3,2–19,12, with the
cursor at x = 24, the icon from x = 32 and the rule at x = 51. It is still the
pop-up over the overworld it has always been, two tiles in from the screen edge
rather than four, and every column that predates the icons — the name, the
quantity, the more-arrow, the pocket name and the money — is still exactly
where it was.

Either `ITEM ICONS` off is still that screen as 1.10.4 drew it: no rule, no
icons.

---

## 1.11.1

**The item icons line up with the words now.**

A list row is sixteen pixels and so is an icon, so 1.11.0 drew each one at its
row's own y and filled the row exactly. But a row holds two lines — the item's
name on its top eight pixels and its price or count underneath — and a Gen 1
glyph inks rows 0 to 6 of its cell, so the name's ink was centred on `y + 3`
and the icon's on `y + 7.5`. Every item read as floating above its own picture.

What a reader pairs is the name and the icon, not the whole cell and the icon,
so the icon is centred on the name: four pixels up puts the two centres within
half a pixel of each other. Four rather than the exact five, because five
would put the mart list's top icon on the header box's bottom border.

Icons are still sixteen apart, so the column shifts as a whole and no two of
them come any closer together. `BAG` follows Gen1ModernBag to 1.10.1 for the
same fix in the bag's own window.

---

## 1.11.0

**Every item has a picture now — in the bag, at the mart, and in the item PC.**

Gen 1 shows a name and a number and nothing else. A POTION and a MAX POTION
are the same row twice; five evolution stones are five rows that differ by one
word; and a TM pocket is fifty-five rows that all read `TMnn`. The suite has
had a sentence for each of them since 1.5.0 — ITEM INFO's descriptions — and a
sentence tells you what a thing is once you have found it. A picture is what
finds it.

So every row in the two mart lists, the item PC's three, and the bag now
carries a 16x16 icon in the column left of its name. A machine carries a disc
in the colour of the type of the move it teaches — read off the move, not off a
table, so a mod that retunes what TM26 teaches recolours its disc with it.

The art is **Pokémon Polished Crystal's**, recolored from that project's own
palette data and scaled to the sixteen pixels a Gen 1 list row is high. It is
not this project's work. `modules/Gen1ItemInfo/CREDITS.md` says who it belongs
to, and says what they ask of anyone who ships it; the same file is in
Gen1ModernBag. Three icons in the set are not theirs: the TM and HM discs, the
LINK CABLE (their ESCAPE ROPE in red — Gen151 sells a cable and nothing
anywhere has drawn one, and a coiled rope is the shape a cable has), and the
GOLD TEETH.

**The mart's and the PC's rows put their number underneath.** An icon takes
two tile columns, and a name that starts after one has 112 pixels to the right
margin — which a `¥2100` and its clearance take fifty of, leaving eight glyphs
and cutting SUPER POTION in half. The price and the count drop to the row's
second line instead, which is where the game itself puts a number when a list
has an icon-sized gap on the left; it is what the bag has always done with a
quantity. Nothing on any of those five screens is truncated any more, which
was not true before the icons.

**The bag's window is one tile wider.** Same problem, different window: the
engine's item box has exactly one spare column, and spending it on a picture
would have cost every twelve-glyph name its last letter — `SUPER POTION`,
`HYPER POTION`, `FULL RESTORE`, `THUNDERSTONE`, `HELIX FOSSIL`, `BIKE VOUCHER`
and `OAK's PARCEL`, which is most of a starting bag. The window grows at the
left instead, tiles 3,2–19,12 rather than 4,2–19,12, and the cursor moves with
it. It is the same pop-up over the overworld it always was, two tiles in from
the screen edge rather than four, and the name column, the quantity column,
the more-arrow, the pocket name and the money have not moved a pixel.

**Two switches, both on.** `ITEM INFO > ITEM ICONS` is the mart's and the item
PC's; `BAG > ITEM ICONS` is the bag's, because the bag draws its own window
and a row under ITEM INFO could not reach it. Either one off is that screen
exactly as 1.10.4 drew it, on the next frame rather than the next boot.

An item may name its own icon: `data.items[id].icon`, if it is a string, is a
path and wins over the shipped set — the same shape `description` has, so a
sprite pack or a mod that adds an item can hand its art to every screen in the
suite without either mod being told. `ITEM INFO` publishes `icon` and
`drawIcon`, and `BAG` publishes `itemIcon` and `drawItemIcon`, for a sibling
with somewhere to put one.

`tools/make_item_icons.py` rebuilds the whole folder from a checkout of the
Polished Crystal pack, and is where the choice of which of their icons stands
for which Gen 1 item is written down. The SURFBOARD is the one placeholder:
nothing anywhere has ever drawn Gen 1's, so the script draws a board-shaped
thing in the set's own idiom — black outline, two shades, lit from the top
left — rather than borrowing an icon that means something else.

**BAG follows Gen1ModernBag to 1.10.0**, which is where the bag half of this
lives. It also fixes the money being printed twice: gen1recomp's item-box path
now opens the standard full-width text box under the window for any list
carrying a footer, and the bag parked the amount there while also drawing it
on the window's border — so the bag had grown back the box Gen1ModernBag 1.2.0
removed, with the same number in it.

---

## 1.10.4

**POKEDEX follows Gen1Dex to 1.5.1, and the overlay that stood in for it goes.**

1.10.3 carried the Pokédex crash fix as `overlays/Gen1Dex/list.lua`, laid over
a submodule pinned at 1.5.0 — because the fix belonged upstream and was not
there yet. It is there now: [Gen1Dex
1.5.1](https://github.com/wild1walker/Gen1Dex/releases/tag/v1.5.1) is the same
fix at its source, with the mod's own suite driving the real screen through the
cursor keys, SELECT, both ends of the wrap and a held key's repeat.

So the pin moves and the overlay is deleted in the same change, which is the
whole of its intended life. `modules/Gen1Dex/list.lua` is upstream's file again
and `tools/build.py --check` agrees; the only thing that reaches the game
differently is four lines of comment that said, from inside the bundle, that
the crash was not a bundle question.

`overlays/` is empty now and the mechanism stays documented in
`tools/build.py`, for the next tracked mod that needs a fix before its own
release carries one.

Nothing about the feature changes. A player on 1.10.3 already had the fix.

## 1.10.3

**The POKEDEX crashed the moment the cursor moved.**

`src/ui/PokedexMenu.lua:116: attempt to call method 'rows' (a number value)`,
in the engine's own `syncScroll`, on the first press of UP or DOWN after the
list came up.

The vanilla dex was a `ListMenu` until gen1recomp rewrote it as a screen of
its own, and the two shapes disagree about the one field this feature has
always written. A `ListMenu` carries `rows` as a number — this list wants six
where vanilla shows seven, because the header and footer boxes took a tile row
each end — and the screen that replaced it carries `rows()` as a method its
own scroll clamp calls. Writing the six over the method left the engine
calling a number.

Which shape the engine has is now asked once, and the six rows are handed over
the way that shape asks for them. Nothing about the screen changes on a build
that still has the list.

It was never a bundle question. Installing GEN1WILD UI without GEN1WILD QOL is
where it happened to be found, but the two halves have nothing to do with this
one: the dex is carried here alone, the other half never touches
`PokedexMenu`, and the standalone
[Gen1Dex](https://github.com/wild1walker/Gen1Dex) hits it the same way. The
suite's halves stand alone, and this was the engine moving underneath all
three of them at once.

### Three settings that had gone quiet with it

The same rewrite took `wrap`, `keyRepeat` and `onSelectKey` with it — they
were `ListMenu` opts, and the screen's own update reads none of them. So
SELECT VIEWS, LIST WRAPS and HOLD TO SCROLL were three rows on the menu that
did nothing, and LEFT/RIGHT paged by the engine's seven over a list showing
six, stepping past an entry each press and never reaching the last one.

All four are answered again, as a layer over the engine's update rather than a
replacement for it: A, B and the side menu never reach it, and every key it
does take is one the engine leaves unbound here or one whose press it would
have spent doing nothing.

### How it is carried

`overlays/Gen1Dex/list.lua`, laid over the pinned submodule on the way into
`modules/` by `tools/build.py`. The fix belongs upstream and should land
there; until it does, an overlay is what keeps this bundle from shipping a
Pokédex that crashes, without editing a submodule this repository does not
own. The next sync that carries the upstream fix should delete it.

`tests/dexlist_test.lua` stands both shapes of the engine screen up headless —
the screen's `rows`/`syncScroll`/`pageScroll`/`update` arithmetic copied
rather than approximated — and drives the list through them. It fails with
exactly the reported error against the code this release fixes.

## 1.10.2

**The lift panel loses its FLOOR header.**

It earned nothing. A box of floor numbers that opens when you read a lift's
button plate, in a lift, is not ambiguous — the word only ever said what the
rows already said, and it was the most expensive thing on the box: it set the
width (nine tiles rather than the six the floors need), and it needed a run of
the top rule knocked out to make room for itself.

Without it the panel is as wide as its widest floor and no wider, which is
what a panel against the edge of the screen should be. Nothing else moves:
same two-tile row pitch, same blank row under the top border, same place
against the right edge, same scrolling for SILPH CO.

`tests/iteminfo_test.lua` now draws the panel rather than only measuring it —
a stub `love.graphics` and a recording `Font`, then assertions on what
actually reached the screen: one box, six tiles wide, five floors printed and
nothing else, sixteen pixels apart, with the cursor a column left of the
labels. It is the guard for the header coming back and for the row pitch
collapsing again, both of which the code believed it had right until someone
looked at it.

## 1.10.1

Three fixes to what 1.10.0 shipped, all found by looking at the screen.

### The lift panel was spaced wrong

Three separate mistakes, all of them the same mistake: it was drawn to a
layout of its own instead of to `src/ui/Menu.lua`'s, which is what every
boxed choice in this game is drawn by.

- **Rows were one tile apart**, not two. Nothing else in the game is spaced
  that way, and it read as a list that had been squashed to fit.
- **Choices ran from the top**, so the slack fell at the bottom. Gen 1
  anchors them to the last interior row and lets the blank row fall under the
  top border — that blank row is what keeps the first choice off the title.
- **The FLOOR label knocked out the whole top rule.** The knock-out was padded
  by a tile at each end, which is right for a sixteen-tile pocket header and,
  in a box this narrow, erased everything between the corners — leaving FLOOR
  floating between two ornaments with no frame attached to it.

The box is now sized so the word keeps a column of rule on each side of it,
and the knock-out is exactly the glyphs, the way `Menu` titles its own box.
Every floor still fits without scrolling anywhere but SILPH CO.

### The LINK CABLE had no description

It is [Gen151](https://github.com/wild1walker/Gen151)'s, registered from
Gen1WildQOL, so nothing in this bundle's table had a line for it — and it
sits on the Celadon 4F shelf beside the four stones, every one of which
explains itself. A row whose neighbours all speak and it does not looks
broken.

It is described here now. Safe either way: only ids the game actually has are
described, and Gen1WildQOL loads first, so the cable is either registered by
then or was never going to be.

### The item PC printed the menu underneath it

`WITHDRAW / DEPOSIT / TOSS / LOG OFF` is pushed **over** the Pokémon Center's
own PC menu, which stays on the stack so `B` comes back to it — and, being a
menu rather than a screen, kept drawing. Both boxes start in the same corner
and are the same width, so for as long as they were the same height nobody
saw it.

They are not the same height. The PC menu sizes itself to its rows and grows
one for `PROF.OAK's PC`, another for `<PK><MN>LEAGUE` once there is a HALL OF
FAME to read, and another for anything `MENU LAYOUT` pins there, while the
item PC's box is a fixed ten tiles. Past four rows the menu underneath
printed its last rows out from under the box on top of it, with a second
bottom border under those: a `LOG OFF` row below a `LOG OFF` row.

The covered menu is now hidden rather than drawn over, through the engine's
own `screen.render_visible`. It keeps its place on the stack and its place in
the `B` chain and comes back the moment the item PC closes — and because
nothing is painted over it, the overworld still shows around the box. The
bedroom PC, which opens with no menu under it at all, is untouched.

This one predates 1.10.0; it is what the PC has always done. It is fixed here
because ITEM INFO is what owns those screens now.

## 1.10.0

**Every item says what it is now**, and four screens that had nowhere to say it
are redrawn.

Two new features, both maintained here rather than tracked:

- **ITEM INFO** — a description for every item in the game, on the item
  itself. The mart's BUY and SELL lists carry it in the clerk's box, following
  the cursor, which is what finally replaces *Take your time.* The item PC's
  WITHDRAW, DEPOSIT and TOSS lists carry it in the same box. And the bag's item
  menu grows an **ABOUT** row that prints it.
- **ELEVATOR PANEL** — the lift's `WHICH FLOOR?` full-screen list becomes a
  small panel against the right edge with every floor on it at once, and the
  car you are standing in stays on the screen behind it.

Both ship on and both switch off live, with no relaunch.

### Where the descriptions live

On `data.items[id].description` — the field Gen 2's own extractor writes for
Gold and Crystal, under the name it writes it under. So this is not a private
table only ITEM INFO can read: anything that wants to show an item description
reads it off the item the way it would on a Gen 2 cart, whether or not this
bundle is the thing that put it there. Item records are extensible by design,
so nothing is taken away — an item gains a field and keeps every one it had.

Eighty-one are written by hand, two lines and eighteen glyphs each, which is
what a Gen 1 text box holds. The fifty-five machines are described from the
move they carry rather than by hand, so a mod that retunes what TM26 teaches
does not leave a description lying. `tests/iteminfo_test.lua` holds the line
budget: a description that would wrap to a third line is a failing build, not
a truncated sentence, because the box shows the last two lines of what it is
given and a third line would eat the first one silently.

### The chrome

The four lists get the frame the rest of the suite uses: a header box with the
title in it (and the money at a mart, where the vanilla screen floats a
separate box in the corner), the rows ruled to the same margins Gen1Dex and
Gen1Party keep, a mark at each end when there is more above or below, and the
game's own text box along the bottom.

Nothing about how any of them *works* changed. Each list is built exactly as
the engine builds it and then has `draw` and `update` swapped; the input, the
scrolling, the quantity selector, the yes/no confirm, what a purchase costs
and what a toss refuses are all the engine's own code, untouched. The mart's
BUY / SELL / QUIT counter keeps the shop showing around it, because that
screen was never opaque and seeing the room you are standing in is the best
thing about it.

## 1.9.0

The status tint is removed from the party list and the box, at the author's
request, along with the rest of the status colour work across the suite.

- **PARTY MENU** → [Gen1Party](https://github.com/wild1walker/Gen1Party) 1.7.0
- **POKEMON BOX** → [Gen1BillsBox](https://github.com/wild1walker/Gen1BillsBox)
  1.5.0

Icons draw as they always did and the palette zone under them is the species
colours again. Both mods' source is byte-identical to the release before the
tint went in, so nothing else moved with it.

`mod.publish` is gone from this bundle's runtime too. It was added for the
feature that is being removed, it never had another caller here, and the two
bundles keep their runtime byte-identical.

## 1.8.1

The status tint on a POKéMON reaches **full-colour icon art** now, in the party
list and the box.

- **PARTY MENU** → [Gen1Party](https://github.com/wild1walker/Gen1Party) 1.6.0
- **POKEMON BOX** → [Gen1BillsBox](https://github.com/wild1walker/Gen1BillsBox)
  1.4.0

It rode a palette zone, and a palette zone only reaches art that goes through
the shade-remap pass -- which full-colour art sits out **by design**, since both
mods mark their icon rect trueColor precisely so the pass does not repaint it
off its red channel. So the tint coloured nothing at all for anyone running a
full-colour icon pack. The icon is now drawn in the condition's colour as well,
which reaches both kinds of art.

The colour comes from `drawColour` in **STATUS COLOURS**
([Gen1WildQOL](https://github.com/wild1walker/Gen1WildQOL) 1.8.0), so the party,
the box and the overworld keep agreeing. **Without Gen1WildQOL 1.8.0 or later
installed there is no tint**, exactly as before.

## 1.8.0

A POKéMON in the party list or the box wears its condition: poisoned is purple,
fainted is grey, and the rest of the statuses have their own colour -- over the
species colours those cells already wear, so a poisoned CHARMANDER still reads
as a CHARMANDER.

- **PARTY MENU** → [Gen1Party](https://github.com/wild1walker/Gen1Party) 1.5.0
- **POKEMON BOX** →
  [Gen1BillsBox](https://github.com/wild1walker/Gen1BillsBox) 1.3.0, on the
  grid and on the party column beside it

The colours are not defined in either. They come from **STATUS COLOURS**, the
feature in [Gen1WildQOL](https://github.com/wild1walker/Gen1WildQOL) 1.7.0 that
turns the overworld purple while you walk poisoned, and which owns one table of
what each condition looks like so these two and the stats page agree instead of
drifting apart. Both ask it; **without Gen1WildQOL installed there is no tint**
and the cells are the species colours exactly as before.

It rides the per-POKéMON zone each screen already builds, so it costs nothing
extra to draw, and full-colour art still sits out the pass untouched.

The Pokédex is deliberately not in that list: a dex entry is a page about a
*species*, so there is no condition there to show.

## 1.7.0

**This bundle no longer puts a row on the game's OPTION screen.** Its settings
live where a mod's settings live: `MODS` > `Gen1WildUI` > `OPTIONS`, which lands
on the same nested screens it always did -- every feature, each with its own
page. Nothing was removed from the menu and nothing moved inside it; only the
way in changed, and there is now one of them instead of two.

The OPTION screen is the game's own, and a bundle of a dozen mods was spending
a line of it on something the mod manager already lists.

Also follows both shared menu features:

- **MENU LAYOUT** ->
  [Gen1MenuManager](https://github.com/wild1walker/Gen1MenuManager) 0.2.8. Its
  `MENU MANAGER` row now sits at the **top** of the OPTION screen, above
  `SPEED`.
- **MOD MANAGER** -> [Gen1ModMenu](https://github.com/wild1walker/Gen1ModMenu)
  0.9.0, which is what makes that possible. Since the engine grouped the OPTION
  screen it lays out the rows its own order names first and appends everything
  else behind them, so no mod could reach the front however it anchored itself.
  A row may now ask by carrying `top`, and rows that ask are lifted. It
  reorders what is drawn, never the flat list the hook built, and it runs
  whatever `STYLE` and `HIDE CANCEL` are set to.

The OPTION screen now reads `MENU MANAGER`, `SPEED`, `VIDEO`, `GRAPHICS`,
`AUDIO`, `PERFORMANCE`, `RULESET`, `BATTLE OPTIONS`, `EXTRAS`, `MODS`, then the
platform rows.

## 1.6.4

Fixes the OPTION screen. Both of the shared menu features moved.

- **MOD MANAGER** -> [Gen1ModMenu](https://github.com/wild1walker/Gen1ModMenu)
  0.8.2. **The screen was showing the wrong rows.** With `STYLE = MODERN` and
  `HIDE CANCEL` on -- both defaults, so this was everyone -- the arrow sat on
  one row while the press edited another, and `MODS` looked like it had been
  taken off the screen entirely. The engine grouped that screen and now keeps
  two lists: the flat one the `ui.options.rows` hook builds, and the one on
  screen, where a group's members collapse into a single opener. The cursor
  counts the second; this mod's `CANCEL`-hiding decoration drew the first, so
  the two disagreed from the top row down. `MODS` is ninth in the view and
  thirtieth in the flat list, which is where it was being drawn. Both halves
  read the view now.
- **MENU LAYOUT** ->
  [Gen1MenuManager](https://github.com/wild1walker/Gen1MenuManager) 0.2.7. Its
  `MENU MANAGER` row is anchored to `MODS` rather than appended, so it sits
  with the other mod rows instead of last of all, behind `CONTROLS`, `DATE
  FORMAT` and the platform rows. Grouping runs after the hook and appends
  whatever the engine's own order does not name, which is what stranded it.

The top level now reads `SPEED`, `VIDEO`, `GRAPHICS`, `AUDIO`, `PERFORMANCE`,
`RULESET`, `BATTLE OPTIONS`, `EXTRAS`, `MODS`, and then the mod rows together:
`Gen1WildUI`, `Gen1WildQOL`, `MENU MANAGER`.

## 1.6.3

Follows [Gen1BattleUI](https://github.com/wild1walker/Gen1BattleUI) to 1.5.2,
which fixes a bug that only appears when **both bundles are installed**.

- **The level-up stat box came up over a blank text box again if
  [Gen1WildQOL](https://github.com/wild1walker/Gen1WildQOL)'s `EXP SHARE` was
  on** — the exact picture 1.4.0 of that mod was written to fix, back for
  anyone running the pair. It was a hook priority rather than the retiming.
  `EXP SHARE` wraps `battle.exp_award` at priority 90 and, in every mode but
  `OFF`, awards the exp itself and returns *without calling through*. The
  engine runs the highest-priority link outermost, so `BATTLE MENUS` sat inside
  it and never ran: the rows were queued exactly as vanilla queues them and
  never re-marked, which is the engine's own two screens — the line prompts, it
  clears, and the stat box arrives over an empty box.
- `BATTLE MENUS` is now the outermost link on that hook. It has to be: it calls
  through and then *reads* what the chain queued, and an inner link cannot read
  a queue built by an outer one that never called through. It costs `EXP SHARE`
  nothing — the award is still theirs, through the engine's own `applyShare`,
  so the rows are the same rows and the retiming finds them.
- A miss no longer fails silently: it logs how many level-up lines were joined,
  how many were expected, and the text it could not match. "Reached and found
  nothing" and "never reached at all" produced the same blank box and neither
  said which.

## 1.6.2

Follows [Gen1BattleUI](https://github.com/wild1walker/Gen1BattleUI) to 1.5.1,
which drops the `gen1_wild_ui` entry from its own `optional_dependencies` —
an optional dependency on this bundle that could never be satisfied, since
this bundle carries that mod as `BATTLE MENUS` and lists it in `conflicts`,
so the engine will not have both installed for it to resolve against.

No module content changed: the rebuild is byte-identical and the whole diff is
the pin and the version map `mod.find` hands out. Nothing in the menu moved.

## 1.6.1

Adds the `LICENSE` this repository never had. Every standalone mod in the suite
ships one and both bundles did not, while the index entry claimed MIT on their
behalf -- so the claim is now in the repository making it, and in the zip.

It is scoped rather than blanket: MIT over the bundling -- the loader, the
feature registry, the runtime, the adapters, the tools, the suites -- and no
claim at all over the mods carried under `modules/`, each of which keeps its
own licence file where the build put it. `BATTLE INTRO` is maintained here and
its original states no terms, so the file says that plainly and leaves them to
its author rather than assigning any.

No code changed.

## 1.6.0

Follows one of its mods; everything else here is already on its newest release.
Its three new rows appear in the menu on their own — the bundle reads every
feature's schema at load — so nothing here needed the edit. No key was renamed
or removed.

- **BATTLE MENUS** → [Gen1BattleUI](https://github.com/wild1walker/Gen1BattleUI)
  1.5.0. **The ball you throw is coloured as itself.** Under `COLORS =
  ADVANCED` every battle sprite took its colour from the SGB zone underneath
  it, so a GREAT BALL and an ULTRA BALL came out the same colour as each other
  and as the grass behind them. The toss, the wobbles and the ball resting
  through the caught text are now each ball's own — red, blue, gold, purple,
  olive — and the Pokémon Center's heal machine lights each ball in the colours
  of the ball that POKéMON was *caught* in rather than painting all six the
  same. The mono colour modes have no per-sprite colour to give and are passed
  straight through, so this is off in them whatever the rows say.
  New rows: `BALL COLOUR`, `BALL BAND` and `CENTER BALLS`, all on.

### Worth knowing before you turn CENTER BALLS on

It is the one thing in either bundle that writes to your save. Gen 1 records
nothing about what caught a POKéMON — the party struct has no ball in it, and
neither does Gen 2's — so the machine can only be told by a field the mod
invents: `mon.caughtBall`, written onto the POKéMON at catch time, only when
that field is empty and never over a value already there. It goes where the
POKéMON goes, through the box and through a trade, and it stays in the save
after an uninstall. It maps to no byte in the real Gen 1 format, so an export
to a `.sav` drops it and a round trip lights every ball red until the party
turns over. Anything caught before this installed heals as a POKE BALL.

Only-if-absent is the rule Pokeball Colors set for that field, which the
feature is ported from and can share a save with.

## 1.5.0

Follows one of its mods; everything else here is already on its newest release.
The new row appears in the menu on its own — the bundle reads every feature's
schema at load — so nothing here needed the edit. No key was renamed or removed.

- **PARTY MENU** → [Gen1Party](https://github.com/wild1walker/Gen1Party) 1.4.0.
  The popup's `SWITCH` becomes `MOVE`, and moving a POKéMON is the box's answer
  rather than the engine's: A lifts the member the cursor is on, it flashes,
  and UP and DOWN carry it through the list a row at a time with the party
  reordered under it as it goes. A lets go; B walks it home. A run of steps is
  an insertion, not an exchange — carry the fourth member to the top and the
  three it passed keep the order they had. The *battle* popup's `SWITCH` is
  left alone: there it means *send this one out*. New row: `MOVE NOT SWITCH`,
  on — off restores the engine's two picks and one exchange exactly.

## 1.4.0

Follows two of its mods; everything else here is already on its newest release.
Each brings one new row, and each appears in the menu on its own — the bundle
reads every feature's schema at load, so an upstream that adds an option needs
no change here. No key was renamed or removed.

- **BATTLE MENUS** → [Gen1BattleUI](https://github.com/wild1walker/Gen1BattleUI)
  1.4.0. The level-up stat box no longer comes up over a blank chat box: the
  line announcing the level was being dismissed and cleared before the window
  was pushed, so the second screen had nothing on it saying what the numbers
  belonged to. New row: `LEVEL-UP BOX`, on.
- **POKEDEX** → [Gen1Dex](https://github.com/wild1walker/Gen1Dex) 1.5.0. A new
  catch asks for its nickname over the dex entry rather than over a blank white
  screen. New row: `NAME IN PLACE`, on.

## 1.3.0

Follows [Gen1BillsBox](https://github.com/wild1walker/Gen1BillsBox) to **1.2.0**
(from 1.1.1). Everything else here is already on its newest release.

1.2.0 publishes an `actions` provider registry on the box popup, which is what
lets another mod hang a row there. `REMEMBER MOVES`, over in
[Gen1WildQOL](https://github.com/wild1walker/Gen1WildQOL) 1.4.0, is the first
thing to use it — so its `BOX REMEMBER` row needs this version of this bundle.

### Fixed

- **`mod.find` handed back the wrong shape, and cross-mod integrations went
  quietly dead.** The engine's own returns a handle — `{ id, version, exports }`
  — and mods read it that way. The bundle's registry answered with the exports
  table itself, so `box.exports` was nil and the integration simply did nothing
  rather than failing. Handles now match the engine's, `tools/build.py` writes
  the version map they carry, and the shape is pinned by a test.
- `tools/check.py` crashed instead of reporting when a Lua file's bytecode
  listing carried a non-UTF-8 byte.

## 1.2.5

**BATTLE MENUS** (Gen1BattleUI 1.2.2 → 1.3.0) — the **XP bar moves into this
bundle**, from Gen1WildQOL. It is a battle UI feature and this is the battle
UI half, and the move is what finally stops the bar lying across the move
panel: over there it was drawn by a wrapper around `battle.draw`, which runs
after every `battle.overlay` link whatever priority they carry, so it could
not be drawn over and clipped itself to `x=88` — where the *vanilla* panel
ends, while Gen1BattleUI's ends at 112. Now the bar and the grid are drawn by
one function, bar first, so the panel covers it and keeps covering it if its
width ever changes. Its row is `XP BAR`, on, under `BATTLE MENUS`.

**Update Gen1WildQOL to 1.3.0 alongside this.** That is the release that drops
its own copy; run 1.2.x of it with this and both bars draw, with the old one
back on top of the panel.

Also from that release: `panelRect` is published for anything that draws after
the battle menus and must not be drawn over, and the mod's published tile
geometry is now the table its drawing actually reads rather than a stale copy
of it.

## 1.2.4

**BATTLE MENUS** (Gen1BattleUI 1.2.1 → 1.2.2) — the type colour is in the
letters now instead of on a chip behind them, and the move names on the
buttons are coloured by their own type as well, so the grid reads as four
types at a glance and the panel says which one the cursor is on. A tile glyph
is black on transparent and `setColor` cannot reach one; a shader throws each
glyph's RGB away and keeps only its alpha, which turns the glyph into a
stencil to fill with the type's colour — the game's own font throughout, in a
different ink. The palette is darker than the familiar type colours because
these are letters on a white box rather than a field behind them. `TYPE
COLOUR` turns it off, and a host with no shaders draws them black.

## 1.2.3

**BATTLE MENUS** (Gen1BattleUI 1.2.0 → 1.2.1) — the move panel reads the name
whole again and is three rows: name, type, PP. Fourteen tiles wide, which is
the narrowest that never cuts a Gen 1 move name, and 48 pixels short of the
full width it used to run to. The EXP bar no longer lies across it: the
overlay hook now carries a priority that draws this mod's layer last. The
move's type sits on a chip in that type's own colour, and `FULL NAMES`
defaults off, so the buttons are the game's own font as before.

## 1.2.2

**BAG** (Gen1ModernBag 1.9.3 → 1.9.4) — `Hold Scroll Speed` now defaults to
`OFF`. 1.2.1 moved it from `FAST` to `NORMAL`, which halved the rate and kept
the thing that made it feel wrong: a threshold. A press either crosses it or
does not, so the same press is one row or a run of them depending on how long
a finger rests — which reads as the list moving by itself rather than as a
speed being too high. `OFF` means a press is a row; the three speeds are all
still there.

**BATTLE MENUS** (Gen1BattleUI 1.1.2 → 1.2.0) — move names print whole. The
tile font is 8 pixels a glyph and a classic cell is seven of them, against
Gen 1's twelve-glyph names, so a move menu that will not fit is drawn in Plain
Pixel — the TTF the engine already ships for its translation mode — at the
largest size whose twelve glyphs still fit the cell. A grid takes it for all
four names or none, so a party whose names all fit is unchanged, and the wide
layout never reaches for it. `FULL NAMES` turns it off.

## 1.2.1

Follows two upstream fixes, both to things a player hits in a battle.

**BAG** (Gen1ModernBag 1.9.2 → 1.9.3) — `Hold Scroll Speed` defaults to
`NORMAL` rather than `FAST`. `FAST` starts repeating after 10 frames held and
then moves a row every 2, so a press about a sixth of a second long stopped
being one step and became thirty rows a second; whether a press crossed that
threshold was a matter of how long a finger rested, which is why it read as
the Bag scrolling by itself. `NORMAL` is Gen1Recomp's own `ListMenu` cadence.
A saved choice is untouched — this moves only players who never set one.

**BATTLE MENUS** (Gen1BattleUI 1.1.0 → 1.1.1) — the move panel no longer
covers the player's own HP. It was drawn twenty tiles wide across rows 8–11,
and `DrawPlayerHUDAndHPBar` puts the name, level, HP bar, HP numbers and
underline across rows 7–11 from x=72 rightwards. It now keeps the footprint of
the vanilla `TYPE/PP` box it stands in for, which is also what keeps anything
else drawn on that side of the screen clear of it.

## 1.2.0

Adds **BATTLE MENUS**, from
[Gen1BattleUI](https://github.com/wild1walker/Gen1BattleUI) — the battle command
and move menus as four buttons in a 2x2 grid instead of a list. Tracked as a
submodule pinned to 1.1.0, like the other seven Wild mods here. It ships on.

It was the one mod in the index that was in neither bundle, which is why
installing it alongside Gen1WildUI raised no conflict: there was nothing to
conflict with. Now that the bundle carries it, `Gen1BattleUI` is in the
manifest's `conflicts` and the two are mutually exclusive, the same way the
other eight features are.

| Row | Ships |
|---|---|
| `MOVE PANEL` — the highlighted move's full name, type and PP above the grid | on |

`BATTLE MENUS` takes a relaunch to switch. The mod has no off switch of its own
to donate — `MOVE PANEL` is a setting within the grid, not a switch for it — so
the bundle gates it at load and the menu marks the row.

## 1.1.0

Adds **BATTLE INTRO**, from
[gen1recomp-widescreen-battle-intro](https://github.com/ShaneMcGovernIE/gen1recomp-widescreen-battle-intro)
by ShaneMcGovernIE — maintained in this repository from here on, like the two
in Gen1WildQOL. It ships on.

The battle intro's flash plays across the whole window instead of inside a
centred 4:3 square, and the out-of-battle poison pulse with it. Two settings
come with it, on the bundle's own screen rather than the engine's OPTIONS
screen:

| Row | Ships |
|---|---|
| `FLASHLESS INTROS` — every battle opens on the Champion fight's outward spiral | off |
| `BLACK OUTRO` — a battle ends on a slow fade to black instead of the white flash | on |

Both are the mod's own defaults, unchanged.

## 1.0.0

First release. The visual half of the Gen1Wild index, consolidated into one
installable mod.

### Features

Each of these is a row in `OPTION > GEN1WILD UI`, switched on or off by
itself, with its own settings one press of A away:

| Feature | From | Ships |
|---|---|---|
| BACKDROPS | [Gen1Arena](https://github.com/wild1walker/Gen1Arena) | on |
| POKEDEX | [Gen1Dex](https://github.com/wild1walker/Gen1Dex) | on |
| POKEMON BOX | [Gen1BillsBox](https://github.com/wild1walker/Gen1BillsBox) | on |
| PARTY MENU | [Gen1Party](https://github.com/wild1walker/Gen1Party) | on |
| BAG | [Gen1ModernBag](https://github.com/wild1walker/Gen1ModernBag) | on |
| MENU LAYOUT † | [Gen1MenuManager](https://github.com/wild1walker/Gen1MenuManager) | on |
| MOD MANAGER † | [Gen1ModMenu](https://github.com/wild1walker/Gen1ModMenu) | on |

† Carried by Gen1WildQOL as well. With both bundles installed exactly one sets
it up, and its settings live under a shared id so they do not move when the
other bundle is the one that wins.

### Notes

- Nothing here changes what any of these mods do. The source is vendored
  unmodified from each mod's own repository and re-read on every sync.
- `POKEDEX` and `POKEMON BOX` are registered before `PARTY MENU`, which reads
  both when they are present — the same order they resolve in when installed
  separately.
- `MOD MANAGER` sets three of its own rows through the engine's mod manager,
  which writes them unprefixed. The runtime keeps both spellings in step so
  those rows behave the same whether they are set from its quick menu or from
  this bundle's.
- Features in this bundle can still be found by features in
  [Gen1WildQOL](https://github.com/wild1walker/Gen1WildQOL): `Gen151` hangs
  catch hints off `Gen1Dex`, and that lookup crosses the split.
