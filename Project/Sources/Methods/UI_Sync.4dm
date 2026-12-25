#DECLARE($board : Object)
// Applies the data-driven button titles, alert colours and tutorial visibility.
// Object properties are form chrome only; the durable values remain in ORDA.
OBJECT SET TITLE(*; "recipeButton1"; $board.recipe1Label)
OBJECT SET TITLE(*; "recipeButton2"; $board.recipe2Label)
OBJECT SET TITLE(*; "recipeButton3"; $board.recipe3Label)
OBJECT SET TITLE(*; "tutorialNext"; $board.tutorialNextLabel)

// Mark the selected recipe shelf button with a warmer fill.
var $slot : Integer
var $buttonName : Text
var $buttonLabel : Text
For ($slot; 1; 3)
	$buttonName:="recipeButton"+String($slot)
	$buttonLabel:=$board["recipe"+String($slot)+"Label"]
	If (Position("●"; $buttonLabel; 1)=1)
		OBJECT SET RGB COLORS(*; $buttonName; "#FAE9DD"; "#5B2C34")
	Else
		OBJECT SET RGB COLORS(*; $buttonName; "#FAE9DD"; "#3B2942")
	End if
End for

If ($board.statusTone="short")
	OBJECT SET RGB COLORS(*; "pillShortBg"; ""; "#EFC45E")
	OBJECT SET RGB COLORS(*; "pillShortText"; "#2B1B33"; "")
	OBJECT SET RGB COLORS(*; "shortageHeadline"; "#D94B38"; "")
Else
	OBJECT SET RGB COLORS(*; "pillShortBg"; ""; "#BFD8C8")
	OBJECT SET RGB COLORS(*; "pillShortText"; "#1E3B2D"; "")
	OBJECT SET RGB COLORS(*; "shortageHeadline"; "#3E7B60"; "")
End if

var $show : Boolean:=$board.tutorialVisible
OBJECT SET VISIBLE(*; "tutorialCard"; $show)
OBJECT SET VISIBLE(*; "tutorialKicker"; $show)
OBJECT SET VISIBLE(*; "tutorialTitle"; $show)
OBJECT SET VISIBLE(*; "tutorialBody"; $show)
OBJECT SET VISIBLE(*; "tutorialBack"; $show)
OBJECT SET VISIBLE(*; "tutorialSkip"; $show)
OBJECT SET VISIBLE(*; "tutorialNext"; $show)
OBJECT SET ENABLED(*; "tutorialBack"; ($board.tutorialStep>0))
