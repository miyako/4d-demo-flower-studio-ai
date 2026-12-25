#DECLARE($key : Text) -> $value : Text
// Reads one small application setting, or an empty text when it is absent.
var $meta : cs.AppMetaEntity
$meta:=ds.AppMeta.query("metaKey = :1"; $key).first()
If ($meta#Null)
	$value:=$meta.metaText
Else
	$value:=""
End if
