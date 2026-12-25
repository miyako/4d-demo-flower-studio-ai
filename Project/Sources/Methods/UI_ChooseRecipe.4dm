#DECLARE($slot : Integer)
// Applies one recipe-shelf choice, then reloads every derived number and the canvas.
If (($slot<1) | ($slot>Form.recipes.length))
	return
End if
If (STEM_ActivateRecipe(Form.recipes[$slot-1].recipeID))
	STEM_LoadBoard(Form)
	UI_Sync(Form)
Else
	ALERT("That recipe could not be applied. Please try again.")
End if
