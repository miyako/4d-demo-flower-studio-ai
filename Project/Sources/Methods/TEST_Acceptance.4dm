// Headless acceptance check. Starts from a fresh data file and leaves the order at 10
// so TEST_ReopenVerify can prove persistence in a separate process.
var $board : Object:=New object
var $pass : Boolean:=True
var $notes : Collection:=New collection

STEM_EnsureSeed
STEM_LoadBoard($board)

$pass:=$pass & ($board.ready=True)
$pass:=$pass & ($board.arrangementQty=12)
$pass:=$pass & ($board.roseRequired=36)
$pass:=$pass & ($board.eucalyptusRequired=24)
$pass:=$pass & ($board.shortageCount=1)
$pass:=$pass & ($board.roseGap=-6)
$notes.push("12 arrangements: rose need="+String($board.roseRequired)+", eucalyptus need="+String($board.eucalyptusRequired)+", rose gap="+String($board.roseGap))

var $reduced : Boolean:=STEM_UpdateOrder(10)
$pass:=$pass & $reduced
STEM_LoadBoard($board)

$pass:=$pass & ($board.arrangementQty=10)
$pass:=$pass & ($board.roseRequired=30)
$pass:=$pass & ($board.eucalyptusRequired=20)
$pass:=$pass & ($board.shortageCount=0)
$pass:=$pass & ($board.shortageUnits=0)
$pass:=$pass & ($board.roseGap=0)
$notes.push("10 arrangements: rose need="+String($board.roseRequired)+", eucalyptus need="+String($board.eucalyptusRequired)+", shortage lines="+String($board.shortageCount))

var $report : Object:=New object("gate"; "acceptance"; "pass"; $pass; "notes"; $notes; "recordedAt"; String(Current date)+" "+String(Current time); "elapsedAcceptance"; true)
File("/PACKAGE/Validation/acceptance.json").setText(JSON Stringify($report; *))
var $word : Text:="FAIL"
var $exitCode : Integer:=1
If ($pass)
	$word:="PASS"
	$exitCode:=0
End if
LOG EVENT(Into system standard outputs; "STEMWISE_ACCEPTANCE "+$word+" "+JSON Stringify($notes))
QUIT 4D($exitCode)
