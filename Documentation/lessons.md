# Lesson entries

## L-01 — Real compilation catches a typed assignment invisible to syntax checking

```text
Lesson ID / trial ID: L-01 / 2026-12-25-flower-studio
Observed at / elapsed minutes: compile gate, ~12 minutes into the working session
Environment and commit: 4D 21.3 LTS 100719, tool4d target arm64_macOS_lib + x86_64_generic; source tree before final commit
Task and owning skill route: whole-project compiler gate; 4dcli / 4dcompile-errors
Expectation: LSP clean implies a simple typed expression compiles.
Observed result and sanitized diagnostic: Compile project returned success=false, error "Invalid constant type : Real" at STEM_DrawCanvas line 6. The line was var $tileCount : Integer:=Min($qty; 12). check-syntax had reported no diagnostics.
Attempts (including unsuccessful ones) and time cost: one compile run exposed it; replaced Min with an explicit If clamp; about 2 minutes.
Minimal reproduction / evidence location: a Real-returning function assigned to an Integer variable in project code; see Validation/history.md.
Fix or workaround, if any: explicit If/Else assignment.
Retest expected / actual: compile success=true, errors=[].
Evidence limits and untested cases: This is a compiler type/host fact, not a general product rule. Compiled-mode runtime beyond the compiler gate was not separately exercised.
Classification: observed fact
Generalization candidate and applicability boundary: 4D compiler/language ownership only; not challenge-level skill content.
Disposition: route elsewhere (existing 4dlang/4dcli guidance already covers the mechanism); do not edit skillset.
```

## L-02 — `#DECLARE`/var type keyword mismatch produced cascading syntax errors

```text
Lesson ID / trial ID: L-02 / 2026-12-25-flower-studio
Observed at / elapsed minutes: first syntax gate, ~15 minutes
Environment and commit: 4D 21.3 LTS 100719 check-syntax; pre-fix source tree
Task and owning skill route: syntax validation and repair; 4dlsp / 4dcompile-errors / 4dlang
Expectation: Integer-like declarations accept Longint.
Observed result and sanitized diagnostic: methods using "Longint" in #DECLARE or var produced "Syntax error in the parameters declaration", "Syntax error" and cascading missing-trailer diagnostics. Replacing Longint with Integer made the methods syntax-clean.
Attempts (including unsuccessful ones) and time cost: broad replacement across the methods; about 3 minutes. No behavior change in the tested range (1–99).
Minimal reproduction / evidence location: a method with a Longint parameter, checked by LSP. Raw first-run log was overwritten by the final pass; the diagnostic text is recorded here.
Fix or workaround, if any: use Integer as the declared type.
Retest expected / actual: check-syntax exit 0 with no diagnostics.
Evidence limits and untested cases: Only the syntax checker was used for this comparison; no standalone minimal file was retained. This is a 4D language/tool detail, not a product preference.
Classification: observed fact
Generalization candidate and applicability boundary: language skill ownership; version-specific claim should be tested by the owning skill.
Disposition: route elsewhere; retain locally only as trial history.
```

## L-03 — Passing an uninitialised Object variable into a project method fails at runtime

```text
Lesson ID / trial ID: L-03 / 2026-12-25-flower-studio
Observed at / elapsed minutes: first headless acceptance run, ~20 minutes
Environment and commit: tool4d 21.3 LTS 100719, fresh data file; pre-fix test harness
Task and owning skill route: headless runtime validation; 4dcli / 4dlang
Expectation: a var $board : Object can be filled by a project method called with $board.
Observed result and sanitized diagnostic: tool4d.4DRT [-10701] Undefined Object in the main task; seeding had completed and the error occurred at the first LoadBoard call.
Attempts (including unsuccessful ones) and time cost: added progressive trace markers to locate the failure, then initialised the test object. About 4 minutes.
Minimal reproduction / evidence location: call a #DECLARE($board : Object) method with an uninitialised var $board : Object. The full trace log was discarded after the fix; the observed diagnostic is recorded here.
Fix or workaround, if any: var $board : Object:=New object.
Retest expected / actual: acceptance and reopen gates passed.
Evidence limits and untested cases: Not a product defect (the form's Form object is always initialised). The probe method used to inspect data was a temporary test aid and was removed.
Classification: observed fact
Generalization candidate and applicability boundary: test-harness construction only; language skill may already document parameter initialization.
Disposition: retain locally; route elsewhere if the owning language skill lacks a minimal example.
```

## L-04 — In-app interaction automation was unavailable, so evidence used real GUI states plus method-level tests

```text
Lesson ID / trial ID: L-04 / 2026-12-25-flower-studio
Observed at / elapsed minutes: GUI evidence pass, ~35 minutes
Environment and commit: macOS desktop, real 4D GUI, source tree before final commit; local Swift helpers for window listing, OCR and synthetic pointer events
Task and owning skill route: capture and inspect real running UI; 4dcli evidence guidance
Expectation: use System Events / osascript or a synthesized click to navigate the tutorial and then capture the cleared order.
Observed result and sanitized diagnostic: osascript System Events was denied with a local accessibility-permission error. A local CGEvent click helper reported posting but produced no observable tutorial change. The cause was not isolated between input permission and coordinates.
Attempts (including unsuccessful ones) and time cost: two click attempts and screenshots; about 5 minutes. Those failed-state screenshots were removed.
Minimal reproduction / evidence location: run the local click helper against the Tutorial skip button; no UI change. The real GUI was then launched against two persisted data states and both windows were captured.
Fix or workaround, if any: used UI data-preparation helper TEST_PrepareClearedDemo plus real GUI launch; used method-level runtime tests for button handlers; captured true desktop windows, never static previews.
Retest expected / actual: both intended screen states are visible in Evidence/screenshots; headless feature tests pass for the underlying button paths. A literal click-through remains untested.
Evidence limits and untested cases: No manual or automated literal click-through of every control; actual user/developer review pending.
Classification: observed fact + environment limitation
Generalization candidate and applicability boundary: evidence-collection technique under a restricted desktop; not product functionality.
Disposition: retain locally; do not claim click-through coverage.
```

## L-05 — Sound business scope and calculation tests, not more screens

```text
Lesson ID / trial ID: L-05 / 2026-12-25-flower-studio
Observed at / elapsed minutes: scope decision, ~10 minutes; confirmed by acceptance tests
Environment and commit: 4D 21.3 LTS 100719, final design
Task and owning skill route: scope control for an MVP; create-new-application-from-brief
Expectation: adding stock editing, a stocktake history and a second event selector would make the board more complete.
Observed result and sanitized diagnostic: the chosen slice already demonstrates the brief end-to-end; extra surfaces would not improve the accepted recipe-multiplication workflow and would enlarge the untested UI. The quantity, recipe and checklist controls cover the workflow with a small, testable state space.
Attempts (including unsuccessful ones) and time cost: considered and rejected the extra surfaces before implementing; no dead UI was shipped.
Minimal reproduction / evidence location: README Deferred scope; acceptance.json and features.json.
Fix or workaround, if any: keep stock as sample data and make one active order explicit.
Retest expected / actual: acceptance and feature reasons stay understandable from a single seed.
Evidence limits and untested cases: This is a product/business choice, not a general rule that fewer screens are always better. A real user may request stock editing or multi-order selection.
Classification: business-only choice
Generalization candidate and applicability boundary: none beyond this trial.
Disposition: retain locally.
```
