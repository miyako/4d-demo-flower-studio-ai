// One handler for the five checklist rows. The checkbox itself already toggled the
// Form.tickN binding; this writes that value back to the PrepSteps record.
var $stepOrder : Integer:=0
var $done : Boolean:=False
Case of
	: (Form Event.objectName="check1")
		$stepOrder:=1
		$done:=Form.tick1
	: (Form Event.objectName="check2")
		$stepOrder:=2
		$done:=Form.tick2
	: (Form Event.objectName="check3")
		$stepOrder:=3
		$done:=Form.tick3
	: (Form Event.objectName="check4")
		$stepOrder:=4
		$done:=Form.tick4
	: (Form Event.objectName="check5")
		$stepOrder:=5
		$done:=Form.tick5
End case
If ($stepOrder>0)
	If (Not(STEM_SetStep($stepOrder; $done)))
		ALERT("That checklist change could not be saved.")
	End if
	STEM_LoadBoard(Form)
	UI_Sync(Form)
End if
