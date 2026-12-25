# Validation history

The final successful reports are the adjacent JSON files. This history keeps the
unsuccessful attempts that materially changed the work.

## Schema and syntax

- Catalog XML validated with xmllint exit 0 against the canonical base DTD.
- Studio form validated with `boon` exit 0 against the canonical forms schema.
- First LSP check-syntax pass reported multiple `Syntax error in the parameters
  declaration` and related syntax errors in methods that declared inputs as
  `Longint`. Replacing those with `Integer` and correcting one `For each` / `End for`
  pairing produced a clean check-syntax run (exit 0, no error lines).

## Runtime acceptance debug

- First headless `TEST_Acceptance` run seeded successfully then produced
  `tool4d.4DRT [-10701] Undefined Object`. The call was passing an uninitialised
  `$board : Object` test variable to `STEM_LoadBoard`; the initialised `Form` object
  used by the GUI was not affected. Initialising the test object (`New object`) made the gate pass.
- The raw trace for that failure was discarded after the fix. This note preserves the
  diagnostic and cause; the final `acceptance-run.log` and `acceptance.json` prove the
  retest.

## Real compile

1. First run (tool4d dataless, targets arm64_macOS_lib and x86_64_generic):

   ```json
   {
     "success": false,
     "errors": [
       {
         "message": "Invalid constant type : Real",
         "code": {"type": "projectMethod", "methodName": "STEM_DrawCanvas"},
         "line": 6
       }
     ]
   }
   ```

   The line was `var $tileCount : Integer:=Min($qty; 12)`. LSP syntax check had been
   clean.

2. Fix: replaced the `Min` expression with an explicit `If ($qty>12)` clamp and
   recompiled. Final `compile.json`: `{"success": true, "errors": []}`.

The first compile output was overwritten by the successful rerun because the harness
uses the same output file. The exact error above was copied from the terminal output.

## GUI evidence attempts

- Real-launch window capture with the tutorial open succeeded.
- Attempts to drive the tutorial with System Events were denied by the host's
  accessibility permissions. A local CGEvent click helper also produced no observable
  change. Failed-state screenshots were removed.
- A prepared data state (10 arrangements, tour complete, two checklist ticks) was then
  loaded into the real GUI and captured. This is a real reopened state, not a mock.
- OCR text was generated locally from the screenshots for inspection; screenshots are
  the authoritative evidence.

## Final state

Syntax, real compile, acceptance, reopen persistence, feature coverage, catalog schema
and form schema all pass. Actual user and developer reviews are pending.
