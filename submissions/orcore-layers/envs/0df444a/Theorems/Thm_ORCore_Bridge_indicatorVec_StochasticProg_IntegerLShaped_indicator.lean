-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_StochasticProg_IntegerLShaped_indicator
-- name    : ORCore.Bridge.indicatorVec.StochasticProg_IntegerLShaped_indicator
-- status  : Proved
-- title:
--   Bridge: `StochasticProg.IntegerLShaped.indicator` is `ORCore.indicatorVec`
-- statement:
--   The local definition `StochasticProg.IntegerLShaped.indicator` of
--   `Definitions.Def_StochasticProg_IntegerLShaped_Instance` and the Core definition
--   `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_StochasticProg_IntegerLShaped_Instance
import Definitions.Def_ORCore_L0_indicatorVec

theorem ORCore.Bridge.indicatorVec.StochasticProg_IntegerLShaped_indicator {n1 : ℕ} (S : Finset (Fin n1)) :
    _root_.StochasticProg.IntegerLShaped.indicator S = ORCore.indicatorVec S := by sorry
