// Real whole-project compiler gate. Run dataless so no data file is required.
MESSAGES OFF
var $result : Object:=Compile project({targets: ["arm64_macOS_lib"; "x86_64_generic"]})
File("/PACKAGE/Validation/compile.json").setText(JSON Stringify($result; *))
var $exitCode : Integer:=0
If ($result.success#True)
	$exitCode:=1
End if
QUIT 4D($exitCode)
