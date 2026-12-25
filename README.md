# Stemwise — Event Recipe Board

> `4d-demo-flower-studio-ai` — a fully automated 4D back-office demo built from a business brief.

A 4D back-office app for a florist: event order, reusable arrangement recipe, live stem ledger and a composition canvas drawn from the recipe.

**Challenge commit:** `fd95fb11` (original application commit before this README was assembled)
**Brief:** Flower studio: event recipe board
**Built:** 2026-12-25 on macOS arm64 with 4D 21.3 LTS (build 100719)

## Screenshots

![Seeded 12-arrangement order showing the rose shortage.](docs/screenshots/01-launch-shortage.png)

*Seeded 12-arrangement order showing the rose shortage.*
![The order reduced to 10 arrangements; the shortage clears and persists after reopening.](docs/screenshots/02-order-ten-cleared.png)

*The order reduced to 10 arrangements; the shortage clears and persists after reopening.*

## Business brief

## 6. Flower studio: event recipe board

A florist assembles arrangements for events but cannot reconcile stems
and deadlines. Build an event order, a reusable arrangement recipe and a
preparation checklist. Consider a colorful composition canvas linked to
ingredient quantities, not a decorative mood board alone.

**Acceptance:** Order twelve arrangements needing three roses and two
eucalyptus stems each; show demand of 36 and 24 respectively, flag a rose
shortage against sample stock of 30, then reduce the order to ten and verify
the shortage clears. Preserve the revised order after reopening.
**Defer:** Supplier APIs, invoicing and route optimisation.
**Learning focus:** Recipe multiplication and live shortage calculations.

## How this project was created — fully automated, from brief to 4D app

This application was produced in one autonomous run of the **`create-new-application-from-brief`** challenge. A human organizer selected the brief, fixed the isolated workspace, pinned the skillset commit, supplied the runtime, deadline, evidence destination and (optionally) an image-generation provider. From that point, the agent did the design, coding, schema, sample data, tutorial, validation and evidence without manual code edits.

The run followed the challenge's own contract:

1. **Preflight** — initialize Git, inspect the target 4D runtime, record the skillset commit and the supported 4D version.
2. **Sketch and design** — summarize the operator and daily pain, sketch two interaction concepts, pick one, and define the smallest valuable end-to-end workflow.
3. **Build** — create the 4D project (catalog, ORDA data layer, forms, startup method, methods, CSS/SVG), deterministic synthetic sample data, non-destructive startup seeding, and an in-app tutorial.
4. **Validate** — run syntax diagnostics, schema/form checks, a real whole-project compile, and runtime acceptance/reopen tests. Each gate is recorded separately; static previews are labelled as previews.
5. **Hand off** — commit source and trial notes, retain sanitized evidence outside the workspace, and report defects, untested paths and limitations honestly.

### Agent and harness

- **Model:** Particle-1 (`freepi/particle`), served by the FreePi provider. One autonomous agent session per brief.
- **Agent harness:** DeepSeek Harness, FreePi Desktop profile (web GUI session).
- **Independence:** the challenge agent was the sole designer and developer. No coding or design was delegated to other agents or models. The optional image-only endpoint was the only permitted external model use; **0 image-generation calls were made** — all artwork is original local SVG/form design.
- **Run date:** 2026-12-25.
- **Skillset:** `miyako/skills` at commit `449dad8f341018fc8cea612004401faccf2012d1` (branch `miyako-application-brief-skill`).

### Skills referenced

The run was governed by `create-new-application-from-brief` and routed implementation and validation through the canonical 4D skills named in its route table, including:

`create-new-application-from-brief`, `4dproject`, `4dtools`, `4dcomponents`, `4dcatalog`, `4dorda`, `4dstartup`, `4dform`, `4dmethods`, `4dcss`, `polish-ui-pass`, `4dlang`, `4dlsp`, `4dcompile-errors`, `4dcli`, `4dlocalise`, `demo-sample-data`, `demo-data-distribution`, `demo-shareable-repo`.

### Run statistics

Measured from the harness session record for this brief (a single turn):

| Metric | Value |
|---|---|
| Total tokens processed | 10,354,280 |
| — uncached input tokens | 375,906 |
| — cached input tokens (cache read) | 9,862,912 |
| — output tokens | 115,462 |
| Actual working time | 24m 46s (model 22m 46s + tools 2m 0s) |
| Agent steps | 117 |
| Agent turns | 1 |

The **actual working time** is the agent's model time plus tool execution time from the harness statistics, not the elapsed wall-clock duration. Token counts include cached prompt reads that dominate long autonomous runs.

### Validation at handoff

- LSP check-syntax reported 0 diagnostics.
- Whole-project compile success (an invalid real constant found by the compiler was fixed).
- Acceptance, reopen and feature-coverage tests all PASS.
- Two real GUI states captured (12-arrangement shortage and 10-arrangement cleared).

The application documentation, launch instructions, tutorial, design notes and full validation evidence are preserved in this repository. The original project README follows below.

---

# Stemwise — event recipe board

Stemwise is a single-window 4D back-office application for a florist who assembles
arrangements for events. It keeps three things on one screen and in one data model:
the event order, the reusable arrangement recipe, and the preparation checklist.

The central idea is **the composition canvas as a calculation**. Each vase drawing
represents one ordered arrangement. The canvas redraws when the quantity or recipe
changes; the stem ledger beside it multiplies every recipe line by that quantity and
compares the result with the stem stock on hand.

## Run it

Tested with **4D 21.3 LTS build 100719** on macOS arm64.

1. Open `Project/Stemwise.4DProject` in 4D (or launch it with a local data file, see below).
2. Let 4D create a data file if it asks. On startup the application seeds one event,
   three recipes, sample stock, an order for 12 arrangements, five preparation steps
   and the guided-tour state.
3. The `Studio` form opens directly.

The reproducible command used during validation was:

```sh
open -na "/Applications/4D 21.3 LTS (100719)/4D.app" --args \
  --project="$PWD/Project/Stemwise.4DProject" \
  --data="$PWD/Data/stemwise.4DD" \
  --create-data
```

No `.4DD` file is committed. Any fresh data file is seeded by `onStartup` through
`APP_Startup`; a second launch reads the existing records and never re-seeds over
them. The data directory is deliberately ignored by Git.

## Acceptance path

The seeded order is **Aurora Gala / Coral Aurora**. Coral Aurora uses **3 Garden Rose**
and **2 Silver Eucalyptus** stems per arrangement (plus 1 spray rose).

| State | Rose need | Eucalyptus need | Stock-ledger result |
|---|---:|---:|---|
| 12 arrangements | 36 | 24 | Garden Rose is short by 6; the canvas shows 12 vases |
| Change Arrangements to 10, then Apply quantity | 30 | 20 | All rows OK, `All clear`, 10 vases |

The change is written to the `EventOrders` record. Closing the application and
reopening the same data file restores the order of 10, the recalculated demand and
the cleared shortage.

`TEST_Acceptance` and `TEST_ReopenVerify` are the repeatable runtime gates for this
path. They are described under [Tests](#tests).

## What the operator can do

- **Read the event order** in the left card: confirmed status, due-in counter,
  arrangement count, total stems and the generated composition canvas.
- **Change the quantities** with the minus/plus buttons or by typing a number.
  `Apply quantity` validates the range 1–99, saves, then reloads all derived values.
- **Choose a reusable recipe** from the shelf (Coral Aurora, Ivory Orchard, Meadow Fizz).
  The selection and quantity persist on the event order.
- **Read the live stem ledger** on the right: ingredient, stems per arrangement,
  total need, on-hand stock, and `OK` or the exact stem-short amount.
- **Tick preparation steps**. Each click updates the underlying `PrepSteps` record and
  the `x of 5 ready` count immediately.
- **Use the in-app guided tour**. It starts on the first launch, can be skipped, and
  is replayed from the `Tutorial` button in the masthead.

The tutorial content is in English in the application. The production notes below
list the localisation work that remains.

## Design

The full review of the two interaction concepts, the selected concept and the
signature interaction is in [Documentation/design-notes.md](Documentation/design-notes.md).
The data contracts and formulas are in [Documentation/schema.md](Documentation/schema.md),
and the operator walkthrough is in [Documentation/tutorial.md](Documentation/tutorial.md).

In short: a dark plum masthead and order card, warm cream canvas, coral action colour,
and a sage event-note card give the screen a floral-studio character. All artwork is
the original vector drawing generated by `STEM_DrawCanvas` at run time from the selected
recipe's palette and the current order. No remote image, icon or model service is used
by the application.

## Tests

The validation helpers are project methods; they are not shown as product controls.
Run each from a terminal. For a fresh acceptance run, remove the target test data
files first (`Data/flower-studio-test.4DD` and its sidecars) or use a new data file.

```sh
# Real whole-project compiler (dataless; writes Validation/compile.json)
"/Applications/4D 21.3 LTS (100719)/tool4d.app/Contents/MacOS/tool4d" \
  --project "$PWD/Project/Stemwise.4DProject" \
  --startup-method=TEST_CompileProject --dataless --skip-onstartup --headless

# Acceptance scenario, starting from a fresh data file
"/Applications/4D 21.3 LTS (100719)/tool4d.app/Contents/MacOS/tool4d" \
  --project "$PWD/Project/Stemwise.4DProject" \
  --startup-method=TEST_Acceptance \
  --data "$PWD/Data/flower-studio-test.4DD" --create-data --skip-onstartup --headless

# Reopen the same data file in a new process and verify persistence
"/Applications/4D 21.3 LTS (100719)/tool4d.app/Contents/MacOS/tool4d" \
  --project "$PWD/Project/Stemwise.4DProject" \
  --startup-method=TEST_ReopenVerify \
  --data "$PWD/Data/flower-studio-test.4DD" --skip-onstartup --headless

# Recipe switching, invalid input, checklist and tutorial state coverage
"/Applications/4D 21.3 LTS (100719)/tool4d.app/Contents/MacOS/tool4d" \
  --project "$PWD/Project/Stemwise.4DProject" \
  --startup-method=TEST_FeatureCoverage \
  --data "$PWD/Data/flower-studio-features.4DD" --create-data --skip-onstartup --headless

# Syntax check (helper binaries are provisioned in tools/ and are not committed)
tools/4dlsp/tool4d-lsp-stdio check-syntax --workspace Project \
  --tool "/Applications/4D 21.3 LTS (100719)/tool4d.app/Contents/MacOS/tool4d"
```

`TEST_PrepareClearedDemo` creates the 10-arrangement, tutorial-completed demonstration
data used for the second screenshot. The completed reports are in `Validation/`:
`compile.json`, `acceptance.json`, `reopen.json` and `features.json`.

The [Evidence](Evidence/README.md) folder holds the two captured running-desktop
screenshots, the machine OCR text used during accessibility-light inspection, and the
validation history. The validation history records a first real-compiler failure that
the syntax checker did not report; it was fixed before the final passing compile.

## Data and code map

- `Project/Sources/catalog.4DCatalog` — seven tables: `Occasions`, `FlowerRecipes`,
  `StockItems`, `StemLines`, `EventOrders`, `PrepSteps`, `AppMeta`, with named links.
- `Project/Sources/Forms/Studio/` — one form, its form method, and one handler per
  control. `ObjectMethods/check.4dm` is shared by all five checklist rows.
- `Project/Sources/Methods/STEM_*` — data operations and rendering:
  `STEM_EnsureSeed`, `STEM_LoadBoard`, `STEM_DrawCanvas`, `STEM_UpdateOrder`,
  `STEM_ActivateRecipe`, `STEM_SetStep`, tutorial state, metadata.
- `Project/Sources/Methods/UI_*` — form-side synchronisation shared by the handlers.
- `Project/Sources/Methods/TEST_*` — compile, acceptance, reopen-persistence and
  feature-coverage gates.
- `Project/Sources/DatabaseMethods/onStartup.4dm` — calls `APP_Startup`.
- `Scripts/` — deterministic catalog/form generators and the local evidence helpers.
- `Documentation/` — design, schema, tutorial walkthrough, trial record and lessons.

## Known limits

- The window is fixed at 1260 × 800, designed for the tested Retina desktop. It is not
  a responsive/resizable layout; report the display bounds if a smaller display needs
  a compact variant.
- Display strings and status labels are inline English. The UI is ready for a later
  XLIFF pass but is not localised, and stored status labels are free text rather than
  stable keys.
- The UI operates on the one active event order and the schema currently seeds one
  event. Additional orders can be stored, but selecting between them in the UI is out
  of scope.
- Save errors are surfaced by rejected operations and alerts where handled, but no
  deliberate disk-full/read-only test was performed.
- No authentication, supplier APIs, invoicing, route optimisation, deployment or
  production-security review is included. Those were explicitly deferred or are
  production gaps, not hidden features.
- The image-generation provider was not called. All visuals are original local vector
  artwork generated in 4D; there are no external image assets or credentials.
- Actual user and 4D-developer review is pending and has not been simulated.
