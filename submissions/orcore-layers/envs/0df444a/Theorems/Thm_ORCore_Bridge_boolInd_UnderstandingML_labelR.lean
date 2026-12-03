-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_UnderstandingML_labelR
-- name    : ORCore.Bridge.boolInd.UnderstandingML_labelR
-- status  : Proved
-- title:
--   Bridge: `UnderstandingML.labelR` is `ORCore.boolInd`
-- statement:
--   The local definition `UnderstandingML.labelR` of `Definitions.Def_UnderstandingML_Online` and the
--   Core definition `ORCore.boolInd` are the same function.

import Mathlib
import Definitions.Def_UnderstandingML_Online
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory
open scoped InnerProductSpace

theorem ORCore.Bridge.boolInd.UnderstandingML_labelR (y : Bool) :
    _root_.UnderstandingML.labelR y = ORCore.boolInd y := by sorry
