#DECLARE($board : Object)
// Keeps the guided-tour copy in one place. The step UI is form chrome, not data.
var $step : Integer:=$board.tutorialStep
If ($step<0)
	$step:=0
End if
If ($step>3)
	$step:=3
End if
var $titles : Collection:=New collection("Meet the event order"; "Read the live stem ledger"; "Solve the shortage"; "Finish the prep")
var $bodies : Collection:=New collection( \
	"Aurora Gala needs 12 Coral Aurora arrangements. Each vase on the canvas is one arrangement, filled with the recipe's exact stems."; \
	"Every recipe line is multiplied by the order. Roses: 3 × 12 = 36. Sample stock is 30, so the ledger flags a 6-stem shortage."; \
	"Set Arrangements to 10 and press Apply quantity. Roses drop to 30, exactly the stock on hand. The alert clears and the canvas redraws."; \
	"Tick each preparation step as the work is done. Changes save immediately, so closing and reopening keeps your revised order.")
$board.tutorialKicker:="GUIDED TOUR  ·  "+String($step+1)+" / 4"
$board.tutorialTitle:=$titles[$step]
$board.tutorialBody:=$bodies[$step]
var $nextLabel : Text:="Next  →"
If ($step=3)
	$nextLabel:="Finish"
End if
$board.tutorialNextLabel:=$nextLabel
$board.tutorialBackLabel:="←  Back"
$board.tutorialStep:=$step
