#DECLARE($board : Object)
// Loads the active order, recipe multiplication, stock ledger, checklist and tour
// into the form object. The same method is used by the form and by headless tests.
$board.ready:=False

var $orderID : Integer:=Num(STEM_GetMeta("activeOrderID"))
var $order : cs.EventOrdersEntity:=ds.EventOrders.query("ID = :1"; $orderID).first()
If ($order=Null)
	$order:=ds.EventOrders.all().first()
End if
If ($order=Null)
	return
End if

var $event : cs.OccasionsEntity:=$order.occasion
var $recipe : cs.FlowerRecipesEntity:=$order.recipe
var $qty : Integer:=$order.arrangementQty
var $days : Integer:=$order.dueDate-Current date

$board.arrangementQty:=$qty
$board.qtyDraft:=$qty
$board.orderID:=$order.ID
$board.occasionName:=$event.occasionName
$board.occasionMeta:=$event.venueName+" · "+$event.clientName
$board.orderStatus:=$order.orderStatus
$board.orderNote:=$order.orderNote
If ($days=1)
	$board.orderKicker:=Uppercase($order.orderStatus)+" ORDER  ·  DUE TOMORROW"
	$board.dueLine:="Due tomorrow  ·  "+$event.statusLabel
Else
	$board.orderKicker:=Uppercase($order.orderStatus)+" ORDER  ·  DUE IN "+String($days)+" DAYS"
	$board.dueLine:="Due "+String($order.dueDate)+"  ·  "+$event.statusLabel
End if
$board.recipeName:=$recipe.recipeName
$board.recipeSubtitle:=$recipe.recipeSubtitle
$board.recipeInUse:=$recipe.recipeName+"  ·  "+String($qty)+" arrangements"

var $ledger : Collection:=New collection
var $totalNeed : Integer:=0
var $totalStock : Integer:=0
var $totalPerRecipe : Integer:=0
var $shortageCount : Integer:=0
var $shortageUnits : Integer:=0
var $firstShort : Text:=""
var $firstShortQty : Integer:=0
var $roseRequired : Integer:=0
var $roseOnHand : Integer:=0
var $roseGap : Integer:=0
var $eucalyptusRequired : Integer:=0
var $eucalyptusOnHand : Integer:=0
var $eucalyptusGap : Integer:=0

var $lines : cs.StemLinesSelection:=$recipe.stemLines.orderBy("sortOrder asc")
var $line : cs.StemLinesEntity
var $stock : cs.StockItemsEntity
var $need : Integer
var $stockQty : Integer
var $gap : Integer
var $statusText : Text
var $row : Object

For each ($line; $lines)
	$stock:=$line.stockItem
	$need:=$line.stemsEach*$qty
	$stockQty:=$stock.onHandQty
	$gap:=$stockQty-$need
	$totalPerRecipe:=$totalPerRecipe+$line.stemsEach
	$totalNeed:=$totalNeed+$need
	$totalStock:=$totalStock+$stockQty
	If ($gap<0)
		$statusText:="SHORT "+String(-$gap)
		$shortageCount:=$shortageCount+1
		$shortageUnits:=$shortageUnits+(-$gap)
		If ($firstShort="")
			$firstShort:=$stock.itemName
			$firstShortQty:=-$gap
		End if
	Else
		$statusText:="OK"
	End if
	If ($stock.itemName="Garden Rose")
		$roseRequired:=$need
		$roseOnHand:=$stockQty
		$roseGap:=$gap
	End if
	If ($stock.itemName="Silver Eucalyptus")
		$eucalyptusRequired:=$need
		$eucalyptusOnHand:=$stockQty
		$eucalyptusGap:=$gap
	End if
	$row:=New object("itemName"; $stock.itemName; "roleLabel"; $line.roleLabel; "perText"; String($line.stemsEach)+" / arrangement"; "needText"; String($need); "stockText"; String($stockQty); "statusText"; $statusText; "gap"; $gap; "need"; $need; "stock"; $stockQty; "colorHex"; $stock.colorHex)
	$ledger.push($row)
End for each

$board.ledger:=$ledger
$board.totalStems:=$totalNeed
$board.totalNeed:=$totalNeed
$board.totalStock:=$totalStock
$board.recipeStems:=$totalPerRecipe
$board.roseRequired:=$roseRequired
$board.roseOnHand:=$roseOnHand
$board.roseGap:=$roseGap
$board.eucalyptusRequired:=$eucalyptusRequired
$board.eucalyptusOnHand:=$eucalyptusOnHand
$board.eucalyptusGap:=$eucalyptusGap
$board.shortageCount:=$shortageCount
$board.shortageUnits:=$shortageUnits

If ($qty=1)
	$board.pillQty:=String($qty)+" arrangement"
Else
	$board.pillQty:=String($qty)+" arrangements"
End if
If ($totalNeed=1)
	$board.pillStems:=String($totalNeed)+" stem"
Else
	$board.pillStems:=String($totalNeed)+" stems"
End if
If ($shortageCount=0)
	$board.pillShort:="Stock ready"
	$board.shortageHeadline:="All clear"
	$board.statusTone:="clear"
Else
	$board.pillShort:="Short "+String($shortageUnits)
	$board.shortageHeadline:="Short "+String($firstShortQty)+" · "+$firstShort
	$board.statusTone:="short"
End if
$board.stockLine:=String($totalStock)+" stems on hand for "+String($totalNeed)+" needed"
$board.calculationLine:=String($qty)+" × "+String($totalPerRecipe)+" stems = "+String($totalNeed)

// Recipe shelf: one button label per reusable recipe.
var $recipes : Collection:=New collection
var $recipeList : cs.FlowerRecipesSelection:=ds.FlowerRecipes.all().orderBy("recipeOrder asc")
var $candidate : cs.FlowerRecipesEntity
var $candidateTotal : Integer
var $candidateLine : cs.StemLinesEntity
var $label : Text
var $index : Integer:=0
For each ($candidate; $recipeList)
	$candidateTotal:=0
	For each ($candidateLine; $candidate.stemLines)
		$candidateTotal:=$candidateTotal+$candidateLine.stemsEach
	End for each
	$label:=$candidate.recipeName+" · "+String($candidateTotal)
	If ($candidate.ID=$recipe.ID)
		$label:="● "+$label
	Else
		$label:="○ "+$label
	End if
	$recipes.push(New object("recipeID"; $candidate.ID; "recipeName"; $candidate.recipeName; "stemTotal"; $candidateTotal; "buttonLabel"; $label))
	$index:=$index+1
End for each
$board.recipes:=$recipes
If ($recipes.length>0)
	$board.recipe1Label:=$recipes[0].buttonLabel
Else
	$board.recipe1Label:=""
End if
If ($recipes.length>1)
	$board.recipe2Label:=$recipes[1].buttonLabel
Else
	$board.recipe2Label:=""
End if
If ($recipes.length>2)
	$board.recipe3Label:=$recipes[2].buttonLabel
Else
	$board.recipe3Label:=""
End if

// The preparation checklist is part of the same event and is persisted item by item.
var $steps : cs.PrepStepsSelection:=$event.prepSteps.orderBy("sortOrder asc")
var $step : cs.PrepStepsEntity
var $doneCount : Integer:=0
var $i : Integer
For ($i; 1; 5)
	If ($i<=$steps.length)
		$step:=$steps[$i-1]
		$board["tick"+String($i)]:=$step.isDone
		$board["step"+String($i)+"Label"]:=$step.stepLabel
		If ($step.isDone)
			$doneCount:=$doneCount+1
		End if
	Else
		$board["tick"+String($i)]:=False
		$board["step"+String($i)+"Label"]:=""
	End if
End for
$board.prepDoneText:=String($doneCount)+" of "+String($steps.length)+" ready"

$board.canvas:=STEM_DrawCanvas($board; $recipe)

var $tutorialState : Text:=STEM_GetMeta("tutorialState")
$board.tutorialState:=$tutorialState
$board.tutorialStep:=Num(STEM_GetMeta("tutorialStep"))
$board.tutorialVisible:=(($tutorialState="pending") | ($tutorialState="inProgress"))
STEM_ApplyTutorial($board)
$board.ready:=True
