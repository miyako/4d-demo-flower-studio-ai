#DECLARE($state : Text)
// Hides the tour and records why it was closed.
STEM_SetMeta("tutorialState"; $state)
If ($state="complete")
	STEM_SetMeta("tutorialStep"; "0")
End if
