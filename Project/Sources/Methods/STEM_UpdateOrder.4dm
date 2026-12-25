#DECLARE($qty : Integer) -> $ok : Boolean
// Guards a realistic order range, then persists the new arrangement count.
If (($qty<1) | ($qty>99))
	return False
End if
var $activeID : Integer:=Num(STEM_GetMeta("activeOrderID"))
var $order : cs.EventOrdersEntity:=ds.EventOrders.query("ID = :1"; $activeID).first()
If ($order=Null)
	return False
End if
$order.arrangementQty:=$qty
var $status : Object:=$order.save()
$ok:=$status.success
