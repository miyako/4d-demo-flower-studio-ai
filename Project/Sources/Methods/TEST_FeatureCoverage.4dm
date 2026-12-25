// Covers the supporting interactions beyond the numeric acceptance gate: recipe reuse,
// checklist persistence and the guided-tour state machine.
var $board : Object:=New object
var $pass : Boolean:=True
var $notes : Collection:=New collection
STEM_EnsureSeed
STEM_LoadBoard($board)
$pass:=$pass & ($board.recipeName="Coral Aurora")

// Invalid order sizes are rejected and leave the stored order untouched.
var $tooLow : Boolean:=STEM_UpdateOrder(0)
var $tooHigh : Boolean:=STEM_UpdateOrder(100)
$pass:=$pass & ($tooLow=False)
$pass:=$pass & ($tooHigh=False)
STEM_LoadBoard($board)
$pass:=$pass & ($board.arrangementQty=12)
$notes.push("Order guards: zero accepted="+String($tooLow)+", 100 accepted="+String($tooHigh)+", quantity still="+String($board.arrangementQty))

// Switching recipe reuses the same stock catalogue and recalculates every need.
$pass:=$pass & STEM_ActivateRecipe(2)
STEM_LoadBoard($board)
$pass:=$pass & ($board.recipeName="Ivory Orchard")
$pass:=$pass & ($board.roseRequired=48)
$pass:=$pass & ($board.eucalyptusRequired=12)
$pass:=$pass & ($board.roseGap=-18)
$pass:=$pass & ($board.shortageCount=1)
$notes.push("Ivory Orchard at 12: rose="+String($board.roseRequired)+", eucalyptus="+String($board.eucalyptusRequired)+", rose gap="+String($board.roseGap))

// Restore the launch recipe and persist a checklist edit.
$pass:=$pass & STEM_ActivateRecipe(1)
$pass:=$pass & STEM_SetStep(2; True)
STEM_LoadBoard($board)
$pass:=$pass & ($board.tick2=True)
$pass:=$pass & ($board.prepDoneText="2 of 5 ready")
$notes.push("Checklist after tick="+$board.prepDoneText)

// The tour starts, advances, then closes as skipped so it stays closed on reload.
STEM_TutorialBegin
var $visible : Boolean:=STEM_TutorialMove(1)
STEM_LoadBoard($board)
$pass:=$pass & ($board.tutorialVisible=True)
$pass:=$pass & ($board.tutorialStep=1)
$visible:=STEM_TutorialMove(4)
STEM_LoadBoard($board)
$pass:=$pass & ($board.tutorialState="complete")
$pass:=$pass & ($board.tutorialVisible=False)
STEM_TutorialHide("skipped")
STEM_LoadBoard($board)
$pass:=$pass & ($board.tutorialVisible=False)
$notes.push("Tour state="+$board.tutorialState+", visible="+String($board.tutorialVisible))

var $word : Text:="FAIL"
var $exitCode : Integer:=1
If ($pass)
	$word:="PASS"
	$exitCode:=0
End if
var $report : Object:=New object("gate"; "feature-coverage"; "pass"; $pass; "notes"; $notes; "recordedAt"; String(Current date)+" "+String(Current time))
File("/PACKAGE/Validation/features.json").setText(JSON Stringify($report; *))
LOG EVENT(Into system standard outputs; "STEMWISE_FEATURES "+$word+" "+JSON Stringify($notes))
QUIT 4D($exitCode)
