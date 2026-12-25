// Reopens the same data file and proves that the revised ten-arrangement order persisted
// and that idempotent seeding did not duplicate any records.
var $board : Object:=New object
var $pass : Boolean:=True
var $notes : Collection:=New collection
STEM_EnsureSeed
STEM_LoadBoard($board)
$pass:=$pass & ($board.ready=True)
$pass:=$pass & ($board.arrangementQty=10)
$pass:=$pass & ($board.roseRequired=30)
$pass:=$pass & ($board.eucalyptusRequired=20)
$pass:=$pass & ($board.shortageCount=0)
$pass:=$pass & ($board.shortageUnits=0)
$pass:=$pass & (ds.Occasions.all().length=1)
$pass:=$pass & (ds.FlowerRecipes.all().length=3)
$pass:=$pass & (ds.EventOrders.all().length=1)
$pass:=$pass & (ds.StemLines.all().length=9)
$notes.push("Reopened order quantity="+String($board.arrangementQty)+", rose need="+String($board.roseRequired)+", eucalyptus need="+String($board.eucalyptusRequired)+", shortage lines="+String($board.shortageCount))
$notes.push("Record counts after reseed: occasions="+String(ds.Occasions.all().length)+", recipes="+String(ds.FlowerRecipes.all().length)+", orders="+String(ds.EventOrders.all().length)+", stem lines="+String(ds.StemLines.all().length))
var $report : Object:=New object("gate"; "reopen-persistence"; "pass"; $pass; "notes"; $notes; "recordedAt"; String(Current date)+" "+String(Current time); "elapsedAcceptance"; false)
File("/PACKAGE/Validation/reopen.json").setText(JSON Stringify($report; *))
var $word : Text:="FAIL"
var $exitCode : Integer:=1
If ($pass)
	$word:="PASS"
	$exitCode:=0
End if
LOG EVENT(Into system standard outputs; "STEMWISE_REOPEN "+$word+" "+JSON Stringify($notes))
QUIT 4D($exitCode)
