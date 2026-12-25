# Evidence index

This folder contains sanitized evidence collected while building the trial. All
sample records are synthetic. No credentials, customer data or real personal data are
present.

## Running-desktop screenshots

| File | State | How it was obtained |
|---|---|---|
| `screenshots/01-launch-shortage.png` | First launch after seeding: 12 arrangements, `Short 6`, tour at step 1/4 | Launched the real 4D 21.3 LTS GUI against a new data file; captured only the `Stemwise — Event Recipe Board` window with `screencapture -l` |
| `screenshots/02-order-ten-cleared.png` | Reopened file after the order was reduced to 10, tour hidden, two checklist ticks done: 30/30 rose and `All clear` | Headless helper prepared persisted data, then the real GUI was launched against that same file and captured |

The `.ocr.txt` files are macOS Vision OCR text from the same screenshots, used to
inspect the running desktop without an image-capable model. OCR is approximate and is
not authoritative for wording. The PNGs are the evidence.

The full desktop frame from the first capture was discarded; only the window capture
is retained.

## Validation files in the workspace

| File | Expected result |
|---|---|
| `Validation/compile.json` | `"success": true`, empty `errors` |
| `Validation/acceptance.json` | `"pass": true`; 12 → rose 36, eucalyptus 24, rose gap −6; 10 → rose 30, eucalyptus 20, shortage lines 0 |
| `Validation/reopen.json` | `"pass": true`; reopened order remains 10, no short lines, seed counts unchanged |
| `Validation/features.json` | `"pass": true`; invalid quantities rejected, recipe switch to Ivory Orchard gives rose 48 / eucalyptus 12, checklist and tour state work |
| `Validation/history.md` | Records the first real-compiler failure, fix, and final passing state |

Additional logs (`*-run.log`, `syntax-check.log`) are retained in the workspace. They
contain environment paths and are not required to understand the result.

## Reproducing the gates

The exact commands are in [README.md](../README.md#tests). In short:

1. `TEST_CompileProject` — real `Compile project` with targets
   `arm64_macOS_lib` and `x86_64_generic`.
2. `TEST_Acceptance` on a fresh `.4DD`, then `TEST_ReopenVerify` on the same data.
3. `TEST_FeatureCoverage` on a fresh `.4DD`.

The source tree tested is the final commit on branch `main`; its hash and the external
copy verification are in the organizer-owned durable evidence directory. Actual user
and 4D-developer reviews remain pending and are not represented here.
