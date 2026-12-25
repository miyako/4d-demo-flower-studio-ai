# Operator guide and in-app tutorial

## First launch

1. Open the project. A sample event, `Aurora Gala`, opens on the Studio board.
2. The guided tour appears over the right side of the board. It is optional; choose
   `Skip tour` to close it or `Next` to walk through it.
3. The order is already real persisted data. Nothing in the tour modifies the order,
   recipe, stock or checklist.

## Guided tour steps

1. **Meet the event order** — the order currently asks for 12 arrangements of
   Coral Aurora. One vase on the canvas represents one arrangement.
2. **Read the live stem ledger** — each recipe line is multiplied by the order.
   Roses: `3 × 12 = 36`. The sample stock is 30, so Garden Rose shows `SHORT 6`.
3. **Solve the shortage** — type `10` in Arrangements (or use minus twice) and press
   `Apply quantity`. Roses become `3 × 10 = 30`; the ledger rows become `OK`, the
   summary becomes `All clear`, and the canvas redraws with 10 vases.
4. **Finish the prep** — tick a preparation step. The count and the saved record update
   immediately. Close and reopen the data file to confirm that the order and ticks persist.

Replay the tour at any time with the `Tutorial` button in the top-right masthead.
The tour always restarts at step one and leaves the current order intact.

## Common actions

- **Change quantity:** use `−`/`+`, type a number, then `Apply quantity`. Values outside
  1–99 are rejected with an alert and the form reloads the stored value. Pressing
  `Apply quantity` after clicking a recipe uses the quantity currently shown.
- **Change recipe:** choose Coral Aurora, Ivory Orchard or Meadow Fizz from the shelf.
  The recipe button and canvas update immediately, and the order is saved with the new
  recipe. Coral Aurora remains the recipe used by the acceptance path.
- **Read a shortage:** the pill at the top of the order card says `Short n`; the
  ledger row says `SHORT n` and names the ingredient; the headline above the ledger
  spells out the first short line. `OK` rows remain visible for context.
- **Checklist:** each tick writes `PrepSteps.isDone` for that event. The count is
  computed from the saved rows when the board reloads.

## Starting from a clean state

The application never resets a non-empty data file automatically. To repeat the
sample experience, create a new local data file (for example through the 4D data-file
chooser or by launching with a new path and `--create-data`). The seed is versioned with
`AppMeta.seedVersion = "1"`; re-opening the same file leaves the operator's changes in
place.

## Recovery and error states

- If no order exists, `STEM_LoadBoard` leaves the form ready but blank; the seed path
  should create the sample order first. The startup guard alerts and exits if seeding
  cannot be confirmed.
- A failed quantity save leaves the stored order unchanged and shows an alert. The
  board is reloaded to show the actual stored value.
- A failed checklist or recipe save shows an alert and reloads the same data. Errors
  are not represented as success.
- The tour state is kept in `AppMeta`; a crash after saving a state does not affect
  order math.

## What remains for a production operator

See the "Known limits" section of [README](../README.md) for fixed window size, inline
English strings, single-active-order scope and the absence of integrations.
