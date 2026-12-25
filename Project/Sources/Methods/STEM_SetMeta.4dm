#DECLARE($key : Text; $value : Text) -> $ok : Boolean
// Upserts one small application setting and reports the save status.
var $meta : cs.AppMetaEntity
var $status : Object
$meta:=ds.AppMeta.query("metaKey = :1"; $key).first()
If ($meta=Null)
	$meta:=ds.AppMeta.new()
	$meta.metaKey:=$key
End if
$meta.metaText:=$value
$status:=$meta.save()
$ok:=$status.success
