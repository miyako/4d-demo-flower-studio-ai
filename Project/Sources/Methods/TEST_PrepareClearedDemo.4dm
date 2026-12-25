// Builds the demonstration data used for screenshots: a fresh seed, a ten-arrangement
// order, two preparation steps ticked, and the guided tour completed (hidden).
STEM_EnsureSeed
STEM_UpdateOrder(10)
STEM_SetStep(2; True)
STEM_SetStep(3; True)
STEM_TutorialHide("complete")
QUIT 4D(0)
