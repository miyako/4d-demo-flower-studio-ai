// Seeds a complete, deterministic demo studio once. Later launches keep user edits.
var $existing : cs.AppMetaEntity
$existing:=ds.AppMeta.query("metaKey = :1"; "seedVersion").first()
If ($existing#Null)
	return
End if

START TRANSACTION

var $ok : Boolean:=True
var $status : Object

// The one event and its order.
var $occasion : cs.OccasionsEntity:=ds.Occasions.new()
$occasion.occasionName:="Aurora Gala"
$occasion.venueName:="The Conservatory"
$occasion.occasionDate:=Current date+3
$occasion.clientName:="Northlight Foundation"
$occasion.statusLabel:="Confirmed"
$occasion.occasionNote:="Twelve low centerpieces for the seated dinner. Use the coral palette approved in the final walkthrough."
$status:=$occasion.save()
$ok:=$ok & $status.success

// Three reusable recipes, each built from the same three stem lines.
var $coral : cs.FlowerRecipesEntity:=ds.FlowerRecipes.new()
$coral.recipeName:="Coral Aurora"
$coral.recipeSubtitle:="Coral rose, silver eucalyptus, spray rose"
$coral.storyNote:="A low, generous centerpiece with a warm coral heart and airy silver-green foliage."
$coral.bloomColor:="#E95645"
$coral.leafColor:="#5E8E76"
$coral.accentColor:="#F5B6A4"
$coral.recipeOrder:=1
$status:=$coral.save()
$ok:=$ok & $status.success

var $ivory : cs.FlowerRecipesEntity:=ds.FlowerRecipes.new()
$ivory.recipeName:="Ivory Orchard"
$ivory.recipeSubtitle:="Ivory rose, silver eucalyptus, spray rose"
$ivory.storyNote:="A softer orchard palette for daytime celebrations, balanced by a single sweep of foliage."
$ivory.bloomColor:="#F8E9D8"
$ivory.leafColor:="#7E9981"
$ivory.accentColor:="#D9B36C"
$ivory.recipeOrder:=2
$status:=$ivory.save()
$ok:=$ok & $status.success

var $meadow : cs.FlowerRecipesEntity:=ds.FlowerRecipes.new()
$meadow.recipeName:="Meadow Fizz"
$meadow.recipeSubtitle:="Golden rose, silver eucalyptus, spray rose"
$meadow.storyNote:="A bright, loose garden mix with rounded golden blooms and a froth of smaller roses."
$meadow.bloomColor:="#F2B544"
$meadow.leafColor:="#6E9C82"
$meadow.accentColor:="#F0D266"
$meadow.recipeOrder:=3
$status:=$meadow.save()
$ok:=$ok & $status.success

// Sample stem inventory. These numbers make the twelve-arrangement shortage repeatable.
var $rose : cs.StockItemsEntity:=ds.StockItems.new()
$rose.itemName:="Garden Rose"
$rose.itemCategory:="Bloom"
$rose.unitLabel:="stems"
$rose.onHandQty:=30
$rose.parLevel:=36
$rose.colorHex:="#E95645"
$status:=$rose.save()
$ok:=$ok & $status.success

var $eucalyptus : cs.StockItemsEntity:=ds.StockItems.new()
$eucalyptus.itemName:="Silver Eucalyptus"
$eucalyptus.itemCategory:="Foliage"
$eucalyptus.unitLabel:="stems"
$eucalyptus.onHandQty:=55
$eucalyptus.parLevel:=48
$eucalyptus.colorHex:="#6F9782"
$status:=$eucalyptus.save()
$ok:=$ok & $status.success

var $spray : cs.StockItemsEntity:=ds.StockItems.new()
$spray.itemName:="Spray Rose"
$spray.itemCategory:="Accent"
$spray.unitLabel:="stems"
$spray.onHandQty:=24
$spray.parLevel:=24
$spray.colorHex:="#F5B6A4"
$status:=$spray.save()
$ok:=$ok & $status.success

// Coral Aurora: 3 roses and 2 eucalyptus stems per arrangement.
var $line : cs.StemLinesEntity
$line:=ds.StemLines.new()
$line.recipe:=$coral
$line.stockItem:=$rose
$line.stemsEach:=3
$line.roleLabel:="Hero bloom"
$line.sortOrder:=1
$status:=$line.save()
$ok:=$ok & $status.success

$line:=ds.StemLines.new()
$line.recipe:=$coral
$line.stockItem:=$eucalyptus
$line.stemsEach:=2
$line.roleLabel:="Airy foliage"
$line.sortOrder:=2
$status:=$line.save()
$ok:=$ok & $status.success

$line:=ds.StemLines.new()
$line.recipe:=$coral
$line.stockItem:=$spray
$line.stemsEach:=1
$line.roleLabel:="Soft accent"
$line.sortOrder:=3
$status:=$line.save()
$ok:=$ok & $status.success

// Ivory Orchard.
$line:=ds.StemLines.new()
$line.recipe:=$ivory
$line.stockItem:=$rose
$line.stemsEach:=4
$line.roleLabel:="Hero bloom"
$line.sortOrder:=1
$status:=$line.save()
$ok:=$ok & $status.success

$line:=ds.StemLines.new()
$line.recipe:=$ivory
$line.stockItem:=$eucalyptus
$line.stemsEach:=1
$line.roleLabel:="Airy foliage"
$line.sortOrder:=2
$status:=$line.save()
$ok:=$ok & $status.success

$line:=ds.StemLines.new()
$line.recipe:=$ivory
$line.stockItem:=$spray
$line.stemsEach:=2
$line.roleLabel:="Soft accent"
$line.sortOrder:=3
$status:=$line.save()
$ok:=$ok & $status.success

// Meadow Fizz.
$line:=ds.StemLines.new()
$line.recipe:=$meadow
$line.stockItem:=$rose
$line.stemsEach:=1
$line.roleLabel:="Hero bloom"
$line.sortOrder:=1
$status:=$line.save()
$ok:=$ok & $status.success

$line:=ds.StemLines.new()
$line.recipe:=$meadow
$line.stockItem:=$eucalyptus
$line.stemsEach:=3
$line.roleLabel:="Airy foliage"
$line.sortOrder:=2
$status:=$line.save()
$ok:=$ok & $status.success

$line:=ds.StemLines.new()
$line.recipe:=$meadow
$line.stockItem:=$spray
$line.stemsEach:=3
$line.roleLabel:="Soft accent"
$line.sortOrder:=3
$status:=$line.save()
$ok:=$ok & $status.success

// The event order starts at twelve and points at the Coral Aurora recipe.
var $order : cs.EventOrdersEntity:=ds.EventOrders.new()
$order.occasion:=$occasion
$order.recipe:=$coral
$order.arrangementQty:=12
$order.dueDate:=Current date+3
$order.orderStatus:="Confirmed"
$order.orderNote:="Client approved the coral palette. Arrange at table height for the Conservatory foyer."
$status:=$order.save()
$ok:=$ok & $status.success

// Preparation checklist for the event.
var $step : cs.PrepStepsEntity
$step:=ds.PrepSteps.new()
$step.occasion:=$occasion
$step.stepLabel:="Confirm recipe and guest count"
$step.isDone:=True
$step.sortOrder:=1
$status:=$step.save()
$ok:=$ok & $status.success

$step:=ds.PrepSteps.new()
$step.occasion:=$occasion
$step.stepLabel:="Check rose stock against demand"
$step.isDone:=False
$step.sortOrder:=2
$status:=$step.save()
$ok:=$ok & $status.success

$step:=ds.PrepSteps.new()
$step.occasion:=$occasion
$step.stepLabel:="Resolve any stem shortfall"
$step.isDone:=False
$step.sortOrder:=3
$status:=$step.save()
$ok:=$ok & $status.success

$step:=ds.PrepSteps.new()
$step.occasion:=$occasion
$step.stepLabel:="Condition stems and hydrate"
$step.isDone:=False
$step.sortOrder:=4
$status:=$step.save()
$ok:=$ok & $status.success

$step:=ds.PrepSteps.new()
$step.occasion:=$occasion
$step.stepLabel:="Assemble, pack and label arrangements"
$step.isDone:=False
$step.sortOrder:=5
$status:=$step.save()
$ok:=$ok & $status.success

If ($ok)
	$ok:=STEM_SetMeta("activeOrderID"; String($order.ID)) & $ok
	$ok:=STEM_SetMeta("tutorialState"; "pending") & $ok
	$ok:=STEM_SetMeta("tutorialStep"; "0") & $ok
	$ok:=STEM_SetMeta("seedVersion"; "1") & $ok
End if

If ($ok)
	VALIDATE TRANSACTION
Else
	CANCEL TRANSACTION
End if
