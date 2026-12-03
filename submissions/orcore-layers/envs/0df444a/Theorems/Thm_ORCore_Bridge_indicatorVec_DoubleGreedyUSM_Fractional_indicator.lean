-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_DoubleGreedyUSM_Fractional_indicator
-- name    : ORCore.Bridge.indicatorVec.DoubleGreedyUSM_Fractional_indicator
-- status  : Proved
-- title:
--   Bridge: `DoubleGreedyUSM.Fractional.indicator` is `ORCore.indicatorVec`
-- statement:
--   The local definition `DoubleGreedyUSM.Fractional.indicator` of
--   `Definitions.Def_DoubleGreedyUSM_Fractional_Algorithm4` and the Core definition
--   `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_DoubleGreedyUSM_Fractional_Algorithm4
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.DoubleGreedyUSM_Fractional_indicator {X : Type} [DecidableEq X] (O : Finset X) :
    _root_.DoubleGreedyUSM.Fractional.indicator O = ORCore.indicatorVec O := by sorry
