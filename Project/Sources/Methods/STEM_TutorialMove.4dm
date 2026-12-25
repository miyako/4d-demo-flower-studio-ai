#DECLARE($step : Integer) -> $visible : Boolean
// Moves the tour by one step and reports whether it should still be visible.
var $state : Text:="inProgress"
If ($step<0)
	$step:=0
End if
If ($step>3)
	$state:="complete"
	$step:=0
End if
STEM_SetMeta("tutorialState"; $state)
STEM_SetMeta("tutorialStep"; String($step))
$visible:=($state="inProgress")
