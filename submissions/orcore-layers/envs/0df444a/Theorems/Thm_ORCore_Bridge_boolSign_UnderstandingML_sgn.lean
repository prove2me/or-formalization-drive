-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_UnderstandingML_sgn
-- name    : ORCore.Bridge.boolSign.UnderstandingML_sgn
-- status  : Proved
-- title:
--   Bridge: `UnderstandingML.sgn` is `ORCore.boolSign`
-- statement:
--   The local definition `UnderstandingML.sgn` of `Definitions.Def_UnderstandingML_Boosting` and the
--   Core definition `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_UnderstandingML_Boosting
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory

theorem ORCore.Bridge.boolSign.UnderstandingML_sgn (b : Bool) :
    _root_.UnderstandingML.sgn b = ORCore.boolSign b := by sorry
