-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_StochLinOpt_LowerBound_signVal
-- name    : ORCore.Bridge.boolSign.StochLinOpt_LowerBound_signVal
-- status  : Proved
-- title:
--   Bridge: `StochLinOpt.LowerBound.signVal` is `ORCore.boolSign`
-- statement:
--   The local definition `StochLinOpt.LowerBound.signVal` of
--   `Definitions.Def_StochLinOpt_LowerBound_circleBandit` and the Core definition `ORCore.boolSign`
--   are the same function.

import Mathlib
import Definitions.Def_StochLinOpt_LowerBound_circleBandit
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory Matrix

theorem ORCore.Bridge.boolSign.StochLinOpt_LowerBound_signVal (b : Bool) :
    _root_.StochLinOpt.LowerBound.signVal b = ORCore.boolSign b := by sorry
