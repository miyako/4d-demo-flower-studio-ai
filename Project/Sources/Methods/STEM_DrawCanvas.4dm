#DECLARE($board : Object; $recipe : cs.FlowerRecipesEntity) -> $picture : Picture
// The composition canvas is generated from the active recipe and the current order
// quantity: one vase equals one arrangement. The tile count visibly falls from twelve
// to ten when the quantity is corrected.
var $qty : Integer:=$board.arrangementQty
var $tileCount : Integer
If ($qty>12)
	$tileCount:=12
Else
	$tileCount:=$qty
End if
var $bloom : Text:=$recipe.bloomColor
var $leaf : Text:=$recipe.leafColor
var $accent : Text:=$recipe.accentColor
var $svg : Text:="<svg xmlns='http://www.w3.org/2000/svg' width='592' height='228' viewBox='0 0 592 228'>"
$svg:=$svg+"<rect x='0' y='0' width='592' height='228' rx='18' fill='#FBF3E9'/>"

var $i : Integer
var $col : Integer
var $row : Integer
var $x : Integer
var $y : Integer
var $cx : Integer

For ($i; 0; $tileCount-1)
	$col:=$i%6
	$row:=$i\6
	$x:=26+($col*90)
	$y:=6+($row*108)
	$cx:=$x+44

	// Ground shadow.
	$svg:=$svg+"<ellipse cx='"+String($cx)+"' cy='"+String($y+102)+"' rx='28' ry='5' fill='#E7D8C8'/>"
	// Three stems fan out of the vase.
	$svg:=$svg+"<line x1='"+String($cx)+"' y1='"+String($y+86)+"' x2='"+String($cx-15)+"' y2='"+String($y+39)+"' stroke='"+$leaf+"' stroke-width='2.4' stroke-linecap='round'/>"
	$svg:=$svg+"<line x1='"+String($cx+2)+"' y1='"+String($y+86)+"' x2='"+String($cx+16)+"' y2='"+String($y+43)+"' stroke='"+$leaf+"' stroke-width='2.4' stroke-linecap='round'/>"
	$svg:=$svg+"<line x1='"+String($cx)+"' y1='"+String($y+86)+"' x2='"+String($cx+1)+"' y2='"+String($y+34)+"' stroke='"+$leaf+"' stroke-width='2.4' stroke-linecap='round'/>"
	// Eucalyptus: two leaves on each of two architectural stems.
	$svg:=$svg+"<ellipse cx='"+String($cx-10)+"' cy='"+String($y+63)+"' rx='8' ry='3.5' fill='"+$leaf+"' transform='rotate(-36 "+String($cx-10)+" "+String($y+63)+")'/>"
	$svg:=$svg+"<ellipse cx='"+String($cx-13)+"' cy='"+String($y+53)+"' rx='7' ry='3.2' fill='"+$leaf+"' transform='rotate(28 "+String($cx-13)+" "+String($y+53)+")'/>"
	$svg:=$svg+"<ellipse cx='"+String($cx+12)+"' cy='"+String($y+63)+"' rx='8' ry='3.5' fill='"+$leaf+"' transform='rotate(36 "+String($cx+12)+" "+String($y+63)+")'/>"
	$svg:=$svg+"<ellipse cx='"+String($cx+15)+"' cy='"+String($y+54)+"' rx='7' ry='3.2' fill='"+$leaf+"' transform='rotate(-28 "+String($cx+15)+" "+String($y+54)+")'/>"
	// Three hero blooms.
	$svg:=$svg+"<circle cx='"+String($cx-15)+"' cy='"+String($y+46)+"' r='10.5' fill='"+$bloom+"'/>"
	$svg:=$svg+"<circle cx='"+String($cx-15)+"' cy='"+String($y+46)+"' r='5' fill='none' stroke='#FFF4EA' stroke-width='1.2'/>"
	$svg:=$svg+"<circle cx='"+String($cx+16)+"' cy='"+String($y+47)+"' r='10.5' fill='"+$bloom+"'/>"
	$svg:=$svg+"<circle cx='"+String($cx+16)+"' cy='"+String($y+47)+"' r='5' fill='none' stroke='#FFF4EA' stroke-width='1.2'/>"
	$svg:=$svg+"<circle cx='"+String($cx+1)+"' cy='"+String($y+34)+"' r='11.2' fill='"+$bloom+"'/>"
	$svg:=$svg+"<circle cx='"+String($cx+1)+"' cy='"+String($y+34)+"' r='5.4' fill='none' stroke='#FFF4EA' stroke-width='1.2'/>"
	// One spray-rose accent at the crown.
	$svg:=$svg+"<circle cx='"+String($cx+9)+"' cy='"+String($y+43)+"' r='4.5' fill='"+$accent+"'/>"
	$svg:=$svg+"<circle cx='"+String($cx+14)+"' cy='"+String($y+38)+"' r='3.2' fill='"+$accent+"'/>"
	// Low ceramic vessel with a coloured lip.
	$svg:=$svg+"<rect x='"+String($cx-15)+"' y='"+String($y+79)+"' width='30' height='27' rx='8' fill='#2B1B33'/>"
	$svg:=$svg+"<rect x='"+String($cx-17)+"' y='"+String($y+78)+"' width='34' height='6' rx='3' fill='"+$accent+"'/>"
End for

If ($qty>12)
	$svg:=$svg+"<rect x='486' y='8' width='94' height='26' rx='13' fill='#27182F'/>"
	$svg:=$svg+"<text x='533' y='25' text-anchor='middle' font-family='Arial' font-size='11' font-weight='bold' fill='#FFFFFF'>+"+String($qty-12)+" more</text>"
End if

$svg:=$svg+"</svg>"

var $xmlRef : Text:=DOM Parse XML variable($svg; False)
SVG EXPORT TO PICTURE($xmlRef; $picture; 1)
DOM CLOSE XML($xmlRef)
