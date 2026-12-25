// Opens the single event recipe board. Seeding is idempotent and non-destructive.
STEM_EnsureSeed
If (STEM_GetMeta("seedVersion")="")
	ALERT("Stemwise could not prepare its sample studio. Check the data file and try again.")
	QUIT 4D
End if
var $window : Integer
$window:=Open form window("Studio"; Plain form window)
DIALOG("Studio"; New object; *)
