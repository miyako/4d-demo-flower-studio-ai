#DECLARE($recipeID : Integer) -> $ok : Boolean
// Switches the active order to another reusable recipe.
var $recipe : cs.FlowerRecipesEntity:=ds.FlowerRecipes.query("ID = :1"; $recipeID).first()
If ($recipe=Null)
	return False
End if
var $activeID : Integer:=Num(STEM_GetMeta("activeOrderID"))
var $order : cs.EventOrdersEntity:=ds.EventOrders.query("ID = :1"; $activeID).first()
If ($order=Null)
	return False
End if
$order.recipe:=$recipe
var $status : Object:=$order.save()
$ok:=$status.success
