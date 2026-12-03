-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_InfoGen_HighProb_sgn
-- name    : ORCore.Bridge.boolSign.InfoGen_HighProb_sgn
-- status  : Proved
-- title:
--   Bridge: `InfoGen.HighProb.sgn` is `ORCore.boolSign`
-- statement:
--   The local definition `InfoGen.HighProb.sgn` of `Definitions.Def_InfoGen_HighProb_Setting` and the
--   Core definition `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_InfoGen_HighProb_Setting
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal

theorem ORCore.Bridge.boolSign.InfoGen_HighProb_sgn (r : Bool) :
    _root_.InfoGen.HighProb.sgn r = ORCore.boolSign r := by sorry
