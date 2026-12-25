#DECLARE($stepOrder : Integer; $done : Boolean) -> $ok : Boolean
// Persists one preparation checklist item.
var $activeID : Integer:=Num(STEM_GetMeta("activeOrderID"))
var $order : cs.EventOrdersEntity:=ds.EventOrders.query("ID = :1"; $activeID).first()
If ($order=Null)
	return False
End if
var $step : cs.PrepStepsEntity:=$order.occasion.prepSteps.query("sortOrder = :1"; $stepOrder).first()
If ($step=Null)
	return False
End if
$step.isDone:=$done
var $status : Object:=$step.save()
$ok:=$status.success
