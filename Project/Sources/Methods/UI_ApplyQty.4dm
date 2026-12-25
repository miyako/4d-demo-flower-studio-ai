#DECLARE($qty : Integer)
// The only write path for the order quantity. Reloading keeps multiplication,
// shortage flags, recipe totals and the canvas in lockstep.
If (STEM_UpdateOrder($qty))
	STEM_LoadBoard(Form)
	UI_Sync(Form)
Else
	ALERT("Enter a whole number of arrangements from 1 to 99.")
	STEM_LoadBoard(Form)
	UI_Sync(Form)
End if
